import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:rename/platform_file_editors/abs_platform_file_editor.dart';
import '../../../../core/classes/cache_helper.dart';
import '../../../../core/classes/dio_helper.dart';
import '../../../../core/classes/failure.dart';
import '../../../../data/repositories/auth/login.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LogInRepository logInRepository;
  LoginCubit({required this.logInRepository})
    : super(LoginState(isPasswordShown: false));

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

  Future<Position> getCurrentPosition() async {
    final currentPosition = await Geolocator.getCurrentPosition(
      locationSettings: LocationSettings(accuracy: LocationAccuracy.best),
    );
    return currentPosition;
  }

  Future<Map<String, double>> safeGetPosition() async {
    try {
      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.low),
      ).timeout(
        const Duration(seconds: 8),
        onTimeout: () => throw Exception('Location timeout'),
      );
      return {'lat': pos.latitude, 'lng': pos.longitude};
    } catch (e) {
      logger.w('Location unavailable, using fallback 0,0 — reason: $e');
      return {'lat': 0.0, 'lng': 0.0};
    }
  }

  void login({required String email, required String password}) async {
    emit(LoginLoadingState(isPasswordShown: state.isPasswordShown));
    try {
      final position = await safeGetPosition();
      final data = {
        "email": email,
        "password": password,
        "lat": position['lat'],
        "lng": position['lng'],
      };
      final result = await logInRepository.postLogIn(data: data);
      CacheHelper.storeAuthToken(result.token!);
      DioHelper.updateAuthKey();
      CacheHelper.storeLang(result.user!.language!);
      CacheHelper.storeName(result.user!.name!);
      CacheHelper.storeEmail(result.user!.email!);
      CacheHelper.storeAvatr(result.user!.avatar ?? '');
      CacheHelper.storeRole(result.user!.isVendor ?? false);
      CacheHelper.storeVerification(result.user!.isVerified ?? false);

      emit(
        LoginSuccessState(
          isPasswordShown: state.isPasswordShown,
          isVerified: result.user!.isVerified!,
        ),
      );
    } on ApiException catch (e) {
      emit(
        LoginFailureState(
          message: e.failure.message,
          isPasswordShown: state.isPasswordShown,
        ),
      );
    } catch (e) {
      emit(
        LoginFailureState(
          message: e.toString(),
          isPasswordShown: state.isPasswordShown,
        ),
      );
    }
  }

  void togglePasswordState() {
    emit(LoginState(isPasswordShown: !state.isPasswordShown));
  }

  Future<void> loginWithApple() async {
    try {
      // Step 1 — Request Apple credential
      final appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
        webAuthenticationOptions: WebAuthenticationOptions(
          clientId: 'com.ezzelarabs.ezzalarabapp-service', // Services ID
          redirectUri: Uri.parse('https://ezzalarabs.com/api/apple/callback'),
        ),
      );

      // Check if identity token exists
      final idToken = appleCredential.identityToken;
      if (idToken == null || idToken.isEmpty) {
        emit(
          LoginFailureState(
            message: "Failed to retrieve Apple identity token.",
            isPasswordShown: false,
          ),
        );
        return;
      }

      // Logging for debugging
      logger.i("✅ Apple credential received");
      logger.e("User ID: ${appleCredential.userIdentifier}");
      logger.e("Email: ${appleCredential.email}");
      logger.e(
        "Full Name: ${appleCredential.givenName} ${appleCredential.familyName}",
      );
      logger.e("Identity Token: $idToken");

      // Step 2 — Get current position safely
      final position = await safeGetPosition();
      // Prepare data for backend
      final data = {
        "provider": "apple",
        "access_token": idToken,
        "lat": position['lat'],
        "lng": position['lng'],
        "platform": Platform.operatingSystem,
      };
      logger.e("Platform.operatingSystem : ${Platform.operatingSystem}");

      // Step 3 — Send to backend for login/verification
      emit(LoginLoadingState(isPasswordShown: false));

      final backendResponse = await logInRepository.socialpostLogIn(data: data);

      // Step 4 — Save user data locally
      if (backendResponse.token != null) {
        CacheHelper.storeAuthToken(backendResponse.token!);
        DioHelper.updateAuthKey();
      }

      if (backendResponse.user != null) {
        CacheHelper.storeName(backendResponse.user!.name ?? '');
        CacheHelper.storeEmail(backendResponse.user!.email ?? '');
        CacheHelper.storeRole(backendResponse.user!.isVendor ?? false);
        CacheHelper.storeAvatr(backendResponse.user!.avatar ?? '');
        CacheHelper.storeVerification(true);
      }

      emit(LoginSuccessState(isPasswordShown: false, isVerified: true));
    } on SignInWithAppleAuthorizationException catch (e) {
      // User cancelled Apple Sign-In
      logger.w("Apple Sign-In cancelled by user: $e");
      emit(
        LoginFailureState(
          message: "Apple Sign-In cancelled.",
          isPasswordShown: false,
        ),
      );
    } on ApiException catch (e) {
      // Backend returned error
      logger.e("Backend login error: ${e.failure.message}");
      emit(
        LoginFailureState(message: e.failure.message, isPasswordShown: false),
      );
    } catch (e, stackTrace) {
      // Other unexpected errors
      logger.e("Unexpected error during Apple login: $e,$stackTrace");
      emit(
        LoginFailureState(
          message: "Unexpected error: ${e.toString()}",
          isPasswordShown: false,
        ),
      );
    }
  }

  Future<void> signInWithGoogle() async {
    try {
      log("====================1111111111================================");
      // Step 1: Trigger Google Sign-In
      final GoogleSignIn _googleSignin = GoogleSignIn.instance;
      await _googleSignin.initialize(
        clientId:
            Platform.isAndroid
                ? "10824520832-19e6fcnaro5efdb421sc017beru2tflo.apps.googleusercontent.com"
                : "10824520832-8ucgb60nke5sgkjbgpd3scnmkjshj4jg.apps.googleusercontent.com",
        serverClientId:
            "10824520832-cecpbb1gl55agl37jisgo5cdgmu1iin3.apps.googleusercontent.com",
      );
      // await _googleSignin.initialize(
      //   clientId:
      //       Platform.isAndroid
      //           ? "671612709890-8rrhbee1fv12kscr940l2s98t6ng2apn.apps.googleusercontent.com"
      //           : "671612709890-1odt44psqobptnod9fqb9rtuosqb56cu.apps.googleusercontent.com",
      //   serverClientId:
      //       "671612709890-1358e7hsjlk6fsfcbik7437phsj5cvfm.apps.googleusercontent.com",
      // );
      log("====================2222222222222================================");
      final GoogleSignInAccount? googleUser = await _googleSignin.authenticate(
        scopeHint: ['email', 'profile'],
      );
      log("====================3333333333333================================");
      if (googleUser == null) {
        log("====================444444444================================");
        emit(
          LoginFailureState(
            message: "Google sign-in cancelled",
            isPasswordShown: false,
          ),
        );
        return;
      }

      log("googleUser.email: ${googleUser.email}");
      log("googleUser.id: ${googleUser.id}");
      log("googleUser.displayName: ${googleUser.displayName}");
      log("googleUser.photoUrl: ${googleUser.photoUrl}");
      log("googleUser.idToken: ${googleUser.authentication.idToken}");
      logger.e("googleUser.idToken: ${googleUser.authentication.idToken}");

      // Step 2: Get authentication details
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      // googleAuth.idToken is what you send to the backend
      final String? idToken = googleAuth.idToken;

      if (idToken == null) {
        emit(
          LoginFailureState(
            message: "Failed to obtain Google ID token",
            isPasswordShown: false,
          ),
        );
        //throw Exception("Failed to obtain Google ID token");
      }
      final position = await safeGetPosition();
      // Send token to backend for verification
      final data = {
        "provider": "google",
        "access_token": idToken,
        "lat": position['lat'],
        "lng": position['lng'],
        "platform": Platform.operatingSystem,
      };
      try {
        emit(LoginLoadingState(isPasswordShown: false));
        final backendResponse = await logInRepository.socialpostLogIn(
          data: data,
        );

        CacheHelper.storeAuthToken(backendResponse.token!);
        DioHelper.updateAuthKey();
        CacheHelper.storeName(backendResponse.user!.name!);
        CacheHelper.storeEmail(backendResponse.user!.email!);
        CacheHelper.storeRole(backendResponse.user!.isVendor!);
        CacheHelper.storeAvatr(backendResponse.user!.avatar ?? '');
        CacheHelper.storeVerification(true);
        emit(LoginSuccessState(isPasswordShown: false, isVerified: true));
      } on ApiException catch (e) {
        emit(
          LoginFailureState(message: e.failure.message, isPasswordShown: false),
        );
      }
    } catch (error) {
      log(error.toString());
      emit(
        LoginFailureState(message: error.toString(), isPasswordShown: false),
      );
    }
  }

  Future<void> loginWithFacebook() async {
    final LoginResult result = await FacebookAuth.instance.login(
      permissions: ['email', 'public_profile'],
    );
    log(result.status.toString());
    if (result.status == LoginStatus.success) {
      final position = await safeGetPosition();
      final accessToken = result.accessToken!.tokenString;

      log("Token............ $accessToken}");

      final data = {
        "provider": "facebook",
        "access_token": accessToken,
        "lat": position['lat'],
        "lng": position['lng'],
        "platform": Platform.operatingSystem,
      };
      try {
        emit(LoginLoadingState(isPasswordShown: false));
        final backendResponse = await logInRepository.socialpostLogIn(
          data: data,
        );
        CacheHelper.storeAuthToken(backendResponse.token!);
        DioHelper.updateAuthKey();
        CacheHelper.storeName(backendResponse.user!.name!);
        CacheHelper.storeEmail(backendResponse.user!.email!);
        CacheHelper.storeAvatr(backendResponse.user!.avatar ?? '');
        CacheHelper.storeRole(backendResponse.user!.isVendor!);
        CacheHelper.storeVerification(true);
        emit(LoginSuccessState(isPasswordShown: false, isVerified: true));
      } on ApiException catch (e) {
        emit(
          LoginFailureState(message: e.failure.message, isPasswordShown: false),
        );
      }
    }
  }
}
