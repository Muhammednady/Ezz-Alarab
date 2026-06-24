import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:ezzalarab/constants/app_urls.dart';
import 'package:ezzalarab/core/classes/dio_helper.dart';
import 'package:ezzalarab/core/classes/failure.dart';
import 'package:rename/platform_file_editors/abs_platform_file_editor.dart';

class VendorProfileProvider {
  VendorProfileProvider();

  // =================== Get Vendor Profile ===================
  Future<Map<String, dynamic>> getVendorProfile() async {
    try {
      log("================ Get Vendor Profile Request ==============");
      log("🔗 URL: ${AppLinks.getVendorProfile}");

      final Response response = await DioHelper.dio.get(
        AppLinks.getVendorProfile,
      );

      log("================ Get Vendor Profile Success ==============");
      log("✅ Status Code: ${response.statusCode}");
      log("✅ Vendor: ${response.data['vendor'] ?? 'N/A'}");

      return response.data;
    } catch (e) {
      log("================ Get Vendor Profile Error ==============");

      if (e is DioException) {
        log("❌ Status Code: ${e.response?.statusCode}");
        log("❌ Response: ${e.response?.data}");
        throw ApiException(failure: ServerFailure.serverError(e));
      }

      log("❌ Unknown Error: $e");
      throw ApiException(
        failure: Failure(message: 'Failed to load vendor profile'),
      );
    }
  }

  // =================== Update Vendor Profile ===================
  Future<Map<String, dynamic>> updateVendorProfile({
    required Map<String, dynamic> data,
    File? logo,
    File? background,
  }) async {
    try {
      log("================ Update Vendor Profile Request ==============");
      log("🔗 URL: ${AppLinks.updateVendorProfile}");
      log("📋 Data: $data");

      FormData formData = FormData.fromMap({...data});

      // Add logo file
      if (logo != null) {
        String fileName = logo.path.split('/').last;
        formData.files.add(
          MapEntry(
            'logo',
            await MultipartFile.fromFile(logo.path, filename: fileName),
          ),
        );
        log("📎 Attached Logo: $fileName");
      }

      // Add background file
      if (background != null) {
        String fileName = background.path.split('/').last;
        formData.files.add(
          MapEntry(
            'background',
            await MultipartFile.fromFile(background.path, filename: fileName),
          ),
        );
        log("📎 Attached Background: $fileName");
      }

      // Laravel Method Spoofing
      formData.fields.add(const MapEntry('_method', 'put'));

      final Response response = await DioHelper.dio.post(
        AppLinks.updateVendorProfile,
        data: formData,
      );

      log("================ Update Vendor Profile Success ==============");
      log("✅ Status Code: ${response.statusCode}");
      log("✅ Message: ${response.data['message']}");

      return response.data;
    } catch (e) {
      log("================ Update Vendor Profile Error ==============");

      if (e is DioException) {
        log("❌ Status Code: ${e.response?.statusCode}");
        log("❌ Response: ${e.response?.data}");
        throw ApiException(failure: ServerFailure.serverError(e));
      }

      if (e is ApiException) {
        throw e;
      }

      log("❌ Unknown Error: $e");
      throw ApiException(failure: Failure(message: e.toString()));
    }
  }

  Future<List<Map<String, dynamic>>> getCategories() async {
    try {
      final Response response = await DioHelper.dio.get(AppLinks.categories);
      logger.e("================categories==============");
      logger.e(response.data);
      logger.e(
        "response.data.runtimeType =====>> ${response.data.runtimeType}",
      );
      final data = response.data;
      if (data is List) {
        return data.map((e) => Map<String, dynamic>.from(e)).toList();
      } else {
        throw ApiException(failure: Failure(message: 'Invalid data format'));
      }
    } catch (e) {
      logger.e("================Error==============");
      logger.e(e);
      if (e is DioException) {
        throw ApiException(failure: ServerFailure.serverError(e));
      }
      throw ApiException(failure: Failure(message: 'Unknown Failure'));
    }
  }

  Future<List<Map<String, dynamic>>> getStates() async {
    try {
      final Response response = await DioHelper.dio.get(AppLinks.states);
      logger.e("=============ListBusinessScreen===states==============");
      logger.e(response.data);
      final data = response.data;
      if (data is List) {
        return data.map((e) => Map<String, dynamic>.from(e)).toList();
      } else {
        throw ApiException(failure: Failure(message: 'Invalid data format'));
      }
    } catch (e) {
      logger.e("============ListBusinessScreen====Error==states============");
      logger.e(e);
      if (e is DioException) {
        throw ApiException(failure: ServerFailure.serverError(e));
      }
      throw ApiException(failure: Failure(message: 'Unknown Failure'));
    }
  }
}
