// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:developer';
import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:ezzalarab/core/classes/cache_helper.dart';

import 'package:ezzalarab/core/classes/failure.dart';
import 'package:ezzalarab/core/functions/pick_file.dart';
import 'package:ezzalarab/data/models/get_profile.dart';
import 'package:ezzalarab/data/repositories/edit_profile.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

part 'edit_profile_state.dart';

class EditProfileCubit extends Cubit<EditProfileState> {
  EditProfileRepository editProfileRepository;
  String? originalEmail; // لحفظ الإيميل الأصلي
  File? selectedAvatarFile; // لحفظ الصورة المختارة مؤقتاً

  EditProfileCubit(this.editProfileRepository)
    : super(
        EditProfileState(isPasswordShown: false, isPasswordRequired: false),
      );

  Future<void> getProfileInfo() async {
    try {
      emit(
        GetProfileLoadingState(
          isPasswordShown: state.isPasswordShown,
          isPasswordRequired: state.isPasswordRequired,
        ),
      );
      final result = await editProfileRepository.getProfileInfo();

      // حفظ الإيميل الأصلي
      originalEmail = result.user!.email;

      emit(
        GetProfileSuccessState(
          isPasswordShown: state.isPasswordShown,
          isPasswordRequired: state.isPasswordRequired,
          userInfo: result.user!,
        ),
      );
    } on ApiException catch (e) {
      emit(
        GetProfileFailureState(
          message: e.failure.message,
          isPasswordShown: state.isPasswordShown,
          isPasswordRequired: state.isPasswordRequired,
        ),
      );
    }
  }

  // دالة للتحقق من تغيير الإيميل
  void checkEmailChanged(String currentEmail) {
    final isEmailChanged =
        originalEmail != null && currentEmail != originalEmail;

    if (isEmailChanged != state.isPasswordRequired) {
      emit(
        EditProfileState(
          isPasswordShown: state.isPasswordShown,
          isPasswordRequired: isEmailChanged,
          selectedAvatar: state.selectedAvatar,
        ),
      );
    }
  }

  Future<Position> getCurrentPosition() async {
    final currentPosition = await Geolocator.getCurrentPosition(
      locationSettings: LocationSettings(accuracy: LocationAccuracy.best),
    );
    return currentPosition;
  }

  Future<String> getAddressFromLatLng(double latitude, double longitude) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        latitude,
        longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        String address =
            "${place.street}, ${place.locality}, ${place.administrativeArea}, ${place.country}";
        return address;
      } else {
        log("No address available");
        return "No address available";
      }
    } catch (e) {
      log("error in getting location ${e.toString()}");
      return "Error: $e";
    }
  }

  late Position currentPosition;
  void getCurrentLocationDetails() async {
    try {
      emit(
        GetCurrentLocationDetailsLoadingState(
          isPasswordShown: state.isPasswordShown,
          isPasswordRequired: state.isPasswordRequired,
          selectedAvatar: state.selectedAvatar,
        ),
      );
      final position = await getCurrentPosition();
      currentPosition = position;
      final locationDetails = await getAddressFromLatLng(
        position.latitude,
        position.longitude,
      );
      log("locationDetails...... $locationDetails");
      emit(
        GetCurrentLocationDetailsSuccessState(
          isPasswordShown: state.isPasswordShown,
          isPasswordRequired: state.isPasswordRequired,
          position: locationDetails,
          selectedAvatar: state.selectedAvatar,
        ),
      );
    } on ApiException catch (e) {
      log("=============get current location===============");
      log(e.failure.message);
      emit(
        GetCurrentLocationDetailsFailureState(
          isPasswordShown: state.isPasswordShown,
          isPasswordRequired: state.isPasswordRequired,
          message: e.failure.message,
          selectedAvatar: state.selectedAvatar,
        ),
      );
    }
  }

  Future<void> updateLocationAndGetProfileInfo() async {
    await updateLiveLocation();
  }

  Future<void> updateLiveLocation() async {
    final location = await getCurrentPosition();
    final data = {"lat": location.latitude, "lng": location.longitude};
    await editProfileRepository.updateLocation(data);
  }

  // اختيار الصورة وعرضها مباشرة
  Future<void> selectAvatar() async {
    try {
      final avatar = await pickFile();

      if (avatar != null) {
        selectedAvatarFile = avatar;
        emit(
          AvatarSelectedState(
            isPasswordShown: state.isPasswordShown,
            isPasswordRequired: state.isPasswordRequired,
            selectedAvatar: avatar,
          ),
        );
      }
    } catch (e) {
      log("Error selecting avatar: $e");
    }
  }

  // رفع الصورة للسيرفر
  Future<void> uploadAvatar() async {
    if (selectedAvatarFile == null) return;

    try {
      emit(
        UpdateAvatarLoadingState(
          isPasswordShown: state.isPasswordShown,
          isPasswordRequired: state.isPasswordRequired,
          selectedAvatar: state.selectedAvatar,
        ),
      );

      final formData = FormData();
      formData.files.add(
        MapEntry<String, MultipartFile>(
          "avatar",
          await MultipartFile.fromFile(selectedAvatarFile!.path),
        ),
      );

      final result = await editProfileRepository.updateAvatar(formData);

      // تحديث الكاش
      if (result.user!.avatar != null && result.user!.avatar!.isNotEmpty) {
        CacheHelper.storeAvatr(result.user!.avatar!);
      }

      // مسح الصورة المؤقتة
      selectedAvatarFile = null;

      emit(
        UpdateAvatarSuccessState(
          isPasswordShown: state.isPasswordShown,
          isPasswordRequired: state.isPasswordRequired,
          selectedAvatar: null,
        ),
      );

      // إعادة تحميل بيانات المستخدم لتحديث الواجهة
      await getProfileInfo();
    } on ApiException catch (e) {
      emit(
        UpdateAvatarFailureState(
          e.failure.message,
          isPasswordShown: state.isPasswordShown,
          isPasswordRequired: state.isPasswordRequired,
          selectedAvatar: state.selectedAvatar,
        ),
      );
    } catch (e) {
      emit(
        UpdateAvatarFailureState(
          "Unknown Error!!!",
          isPasswordShown: state.isPasswordShown,
          isPasswordRequired: state.isPasswordRequired,
          selectedAvatar: state.selectedAvatar,
        ),
      );
    }
  }

  void editProfile({
    required String email,
    String? password,
    required String name,
    String? phone,
  }) async {
    emit(
      EditProfileLoadingState(
        isPasswordShown: state.isPasswordShown,
        isPasswordRequired: state.isPasswordRequired,
        selectedAvatar: state.selectedAvatar,
      ),
    );

    // التحقق من تغيير الإيميل
    final isEmailChanged = originalEmail != null && email != originalEmail;

    // إذا تم تغيير الإيميل ولم يتم إدخال كلمة المرور
    if (isEmailChanged && (password == null || password.isEmpty)) {
      emit(
        EditProfileFailureState(
          message: "Password is required when changing email",
          isPasswordShown: state.isPasswordShown,
          isPasswordRequired: state.isPasswordRequired,
          selectedAvatar: state.selectedAvatar,
        ),
      );
      return;
    }

    // بناء البيانات المطلوبة فقط
    Map<String, dynamic> data = {"name": name};

    // إضافة الإيميل فقط إذا تم تغييره
    if (isEmailChanged) {
      data["email"] = email;
      data["password"] = password;
    }

    // إضافة الهاتف إذا كان موجود
    if (phone != null && phone.isNotEmpty) {
      data["phone"] = phone;
    }

    try {
      final result = await editProfileRepository.updateProfileInfo(data);

      // تحديث الكاش
      CacheHelper.storeName(result.user!.name!);
      if (result.user!.email != null) {
        CacheHelper.storeEmail(result.user!.email!);
        originalEmail = result.user!.email; // تحديث الإيميل الأصلي
      }
      if (result.user!.phone != null) {
        CacheHelper.storePhone(result.user!.phone!);
      }

      emit(
        EditProfileSuccessState(
          isPasswordShown: state.isPasswordShown,
          isPasswordRequired: false, // إعادة تعيين
          selectedAvatar: state.selectedAvatar,
        ),
      );
    } on ApiException catch (e) {
      emit(
        EditProfileFailureState(
          message: e.failure.message,
          isPasswordShown: state.isPasswordShown,
          isPasswordRequired: state.isPasswordRequired,
          selectedAvatar: state.selectedAvatar,
        ),
      );
    }
  }

  void togglePasswordState() {
    emit(
      EditProfileState(
        isPasswordShown: !state.isPasswordShown,
        isPasswordRequired: state.isPasswordRequired,
        selectedAvatar: state.selectedAvatar,
      ),
    );
  }

  // إلغاء اختيار الصورة
  void cancelAvatarSelection() {
    selectedAvatarFile = null;
    emit(
      EditProfileState(
        isPasswordShown: state.isPasswordShown,
        isPasswordRequired: state.isPasswordRequired,
        selectedAvatar: null,
      ),
    );
  }
}
