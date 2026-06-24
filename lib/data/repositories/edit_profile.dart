import 'dart:developer';
import 'package:dio/dio.dart';
import '../models/edit_profile.dart';
import '../models/get_profile.dart';
import '../providers/edit_profile.dart';

class EditProfileRepository {
  EditProfileRepository({required this.editProfileProvider});
  EditProfileProvider editProfileProvider;

  Future<GetProfileModel> getProfileInfo() async {
    try {
      final result = await editProfileProvider.getProfileInfo();
      return GetProfileModel.fromJson(result);
    } catch (e) {
      throw e;
    }
  }

  Future<EditProfileModel> updateProfileInfo(Map data) async {
    try {
      final result = await editProfileProvider.updateProfileInfo(data);
      return EditProfileModel.fromJson(result);
    } catch (e) {
      log(e.toString());
      throw e;
    }
  }

  Future<EditProfileModel> updateAvatar(FormData formData) async {
    try {
      final result = await editProfileProvider.updateAvatar(formData);
      return EditProfileModel.fromJson(result);
    } catch (e) {
      log(e.toString());
      throw e;
    }
  }

  Future<EditProfileModel> updateLocation(Map data) async {
    try {
      final result = await editProfileProvider.updateLocation(data);
      return EditProfileModel.fromJson(result);
    } catch (e) {
      log(e.toString());
      throw e;
    }
  }
}
