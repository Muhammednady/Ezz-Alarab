import 'package:bloc/bloc.dart';
import '../../../../core/classes/cache_helper.dart';
import '../../../../core/classes/dio_helper.dart';
import '../../../../core/classes/failure.dart';
import '../../../../data/repositories/auth/sign_up.dart';
import 'package:geolocator/geolocator.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final SignUpRepository signUpRepository;
  RegisterCubit(this.signUpRepository)
    : super(
        RegisterState(
          isChecked: false,
          isConfirmPasswordShown: false,
          isPasswordShown: false,
        ),
      );

  void changeCheckBoxState() {
    emit(
      RegisterState(
        isChecked: !state.isChecked,
        isPasswordShown: state.isPasswordShown,
        isConfirmPasswordShown: state.isConfirmPasswordShown,
      ),
    );
  }

  void togglePasswordState() {
    emit(
      RegisterState(
        isChecked: state.isChecked,
        isPasswordShown: !state.isPasswordShown,
        isConfirmPasswordShown: state.isConfirmPasswordShown,
      ),
    );
  }

  void togglePasswordConfirmState() {
    emit(
      RegisterState(
        isChecked: state.isChecked,
        isPasswordShown: state.isPasswordShown,
        isConfirmPasswordShown: !state.isConfirmPasswordShown,
      ),
    );
  }

  Future<Position> getCurrentPosition() async {
    final currentPosition = await Geolocator.getCurrentPosition(
      locationSettings: LocationSettings(accuracy: LocationAccuracy.best),
    );
    return currentPosition;
  }

  void register({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    emit(
      RegisterLoadingState(
        isChecked: state.isChecked,
        isPasswordShown: state.isPasswordShown,
        isConfirmPasswordShown: state.isConfirmPasswordShown,
      ),
    );

    final currentLocation = await getCurrentPosition();
    final data = {
      "name": name,
      "email": email,
      "password": password,
      "confirm_password": confirmPassword,
      "lat": currentLocation.latitude ?? '',
      "lng": currentLocation.longitude ?? '',
    };

    try {
      final result = await signUpRepository.signUp(data);
      CacheHelper.storeAuthToken(result.token ?? '');
      DioHelper.updateAuthKey();
      CacheHelper.storeEmail(result.user?.email ?? '');
      CacheHelper.storeName(result.user?.name ?? '');
      CacheHelper.storeAvatr(result.user!.avatar??'');
      CacheHelper.storeVerification(result.user!.isVerified??false);
      emit(
        RegisterSuccessState(
          isChecked: state.isChecked,
          isPasswordShown: state.isPasswordShown,
          isConfirmPasswordShown: state.isConfirmPasswordShown,
        ),
      );
    } on ApiException catch (e) {
      emit(
        RegisterFailureState(
          message: e.failure.message,
          isChecked: state.isChecked,
          isPasswordShown: state.isPasswordShown,
          isConfirmPasswordShown: state.isConfirmPasswordShown,
        ),
      );
    }
  }

    Future<void> checkLocationPermission() async {
    // Implement location fetching logic here

    bool serviceEnabled;
    LocationPermission permission;

    // Test if location services are enabled.
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Location services are not enabled don't continue
      // accessing the position and request users of the
      // App to enable the location services.
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        // Permissions are denied, next time you could try
        // requesting permissions again (this is also where
        // Android's shouldShowRequestPermissionRationale
        // returned true. According to Android guidelines
        // your App should show an explanatory UI now.
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      // Permissions are denied forever, handle appropriately.
      return Future.error(
        'Location permissions are permanently denied, we cannot request permissions.',
      );
    }

    // logger.e(
    //   "Current location: ${currentPosition.latitude}, ${currentPosition.longitude}",
    // );
  }
}
