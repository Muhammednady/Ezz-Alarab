import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:ezzalarab/constants/app_urls.dart';
import 'package:ezzalarab/core/classes/dio_helper.dart';
import 'package:ezzalarab/core/classes/failure.dart';

class DetailsOfJobProvider {
  DetailsOfJobProvider();

  Future<Map<String, dynamic>> getJobDetails(int jobId) async {
    try {
      log("================Get Job Details Request==============");
      log("🔗 URL: ${AppLinks.getVendorJobs}/$jobId");

      final Response response = await DioHelper.dio.get(
        "${AppLinks.getVendorJobs}/$jobId",
      );

      log("================Get Job Details Success==============");
      log("✅ Status Code: ${response.statusCode}");
      log("✅ Response: ${response.data}");

      return response.data;
    } catch (e) {
      log("================Get Job Details Error==============");

      if (e is DioException) {
        log("❌ Status Code: ${e.response?.statusCode}");
        log("❌ Response: ${e.response?.data}");
        throw ApiException(failure: ServerFailure.serverError(e));
      }

      log("❌ Unknown Error: $e");
      throw ApiException(
        failure: Failure(message: 'Failed to load job details'),
      );
    }
  }

  Future<Map<String, dynamic>> getJobApplicants({
    required int jobId,
    int page = 1,
  }) async {
    try {
      log("================Get Job Applicants Request==============");
      log("🔗 URL: ${AppLinks.getVendorJobs}/$jobId/applicants");
      log("📋 Page: $page");

      final Response response = await DioHelper.dio.get(
        "${AppLinks.getVendorJobs}/$jobId/applicants",
        queryParameters: {'page': page},
      );

      log("================Get Job Applicants Success==============");
      log("✅ Status Code: ${response.statusCode}");
      log("✅ Total Applicants: ${response.data['items']?.length ?? 0}");

      return response.data;
    } catch (e) {
      log("================Get Job Applicants Error==============");

      if (e is DioException) {
        log("❌ Status Code: ${e.response?.statusCode}");
        log("❌ Response: ${e.response?.data}");
        throw ApiException(failure: ServerFailure.serverError(e));
      }

      log("❌ Unknown Error: $e");
      throw ApiException(
        failure: Failure(message: 'Failed to load applicants'),
      );
    }
  }

  Future<Map<String, dynamic>> closeJob(int jobId) async {
    try {
      log("================Close Job Request==============");
      log("🔗 URL: ${AppLinks.getVendorJobs}/$jobId/close");

      final Response response = await DioHelper.dio.get(
        "${AppLinks.getVendorJobs}/$jobId/close",
      );

      log("================Close Job Success==============");
      log("✅ Status Code: ${response.statusCode}");
      log("✅ Response: ${response.data}");

      return response.data;
    } catch (e) {
      log("================Close Job Error==============");

      if (e is DioException) {
        log("❌ Status Code: ${e.response?.statusCode}");
        log("❌ Response: ${e.response?.data}");
        throw ApiException(failure: ServerFailure.serverError(e));
      }

      log("❌ Unknown Error: $e");
      throw ApiException(failure: Failure(message: 'Failed to close job'));
    }
  }

  Future<Map<String, dynamic>> openJob(int jobId) async {
    try {
      log("================Open Job Request==============");
      log("🔗 URL: ${AppLinks.getVendorJobs}/$jobId/open");

      final Response response = await DioHelper.dio.get(
        "${AppLinks.getVendorJobs}/$jobId/open",
      );

      log("================Open Job Success==============");
      log("✅ Status Code: ${response.statusCode}");
      log("✅ Response: ${response.data}");

      return response.data;
    } catch (e) {
      log("================Open Job Error==============");

      if (e is DioException) {
        log("❌ Status Code: ${e.response?.statusCode}");
        log("❌ Response: ${e.response?.data}");
        throw ApiException(failure: ServerFailure.serverError(e));
      }

      log("❌ Unknown Error: $e");
      throw ApiException(failure: Failure(message: 'Failed to open job'));
    }
  }

  // ✅ إضافة method التعديل
  Future<Map<String, dynamic>> updateJob({
    required int jobId,
    required Map<String, dynamic> data,
  }) async {
    try {
      log("================Update Job Request==============");
      log("🔗 URL: ${AppLinks.getVendorJobs}/$jobId");
      log("📋 Data: $data");

      // بناء الـ FormData
      FormData formData = FormData();

      // أضف الـ _method للـ Laravel
      formData.fields.add(const MapEntry('_method', 'put'));

      // أضف باقي الـ data
      data.forEach((key, value) {
        if (value != null) {
          formData.fields.add(MapEntry(key, value.toString()));
        }
      });

      // اطبع الـ FormData للـ debugging
      log("📋 FormData Fields:");
      for (var field in formData.fields) {
        log("  ${field.key}: ${field.value}");
      }

      final Response response = await DioHelper.dio.post(
        "${AppLinks.getVendorJobs}/$jobId",
        data: formData,
      );

      log("================Update Job Success==============");
      log("✅ Status Code: ${response.statusCode}");
      log("✅ Response: ${response.data}");

      return response.data;
    } catch (e) {
      log("================Update Job Error==============");

      if (e is DioException) {
        log("❌ Status Code: ${e.response?.statusCode}");
        log("❌ Response: ${e.response?.data}");
        throw ApiException(failure: ServerFailure.serverError(e));
      }

      log("❌ Unknown Error: $e");
      throw ApiException(failure: Failure(message: 'Failed to update job'));
    }
  }
}
