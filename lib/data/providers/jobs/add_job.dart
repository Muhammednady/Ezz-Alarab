// providers/job/job_provider.dart
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:ezzalarab/constants/app_urls.dart' show AppLinks;
import 'package:ezzalarab/core/classes/dio_helper.dart';
import 'package:ezzalarab/core/classes/failure.dart';

class AddJobProvider {
  AddJobProvider();

  Future<Map<String, dynamic>> addJob({
    required Map<String, dynamic> data,
  }) async {
    try {
      log("================Preparing Add Job Request==============");
      log("🔗 URL: ${AppLinks.addJob}");
      log("📦 Data: $data");

      log("📋 Headers: ${DioHelper.dio.options.headers}");

      final Response response = await DioHelper.dio.post(
        AppLinks.addJob,
        data: data,
      );

      log("================Add Job Success==============");
      log("✅ Status Code: ${response.statusCode}");
      log("✅ Response: ${response.data}");

      return response.data;
    } catch (e) {
      log("================Add Job Error==============");

      if (e is DioException) {
        log("❌ Error Type: DioException");
        log("❌ Status Code: ${e.response?.statusCode}");
        log("❌ Response Data: ${e.response?.data}");
        log("❌ Request Headers: ${e.requestOptions.headers}");
        log("❌ Request URL: ${e.requestOptions.uri}");
        log("❌ Request Data: ${e.requestOptions.data}");

        if (e.response?.statusCode == 403) {
          final message =
              e.response?.data['message'] ??
              'You are not authorized to add jobs';
          throw ApiException(failure: Failure(message: message));
        }

        throw ApiException(failure: ServerFailure.serverError(e));
      }

      log("❌ Unknown Error: $e");
      throw ApiException(failure: Failure(message: 'Unknown Failure'));
    }
  }

  // Future<Map<String, dynamic>> getJobs() async {
  //   try {
  //     log("================Preparing Get Jobs Request==============");
  //     log("🔗 URL: ${AppLinks.getJobs}");

  //     final Response response = await DioHelper.dio.get(AppLinks.getJobs);

  //     log("================Get Jobs Success==============");
  //     log("✅ Status Code: ${response.statusCode}");
  //     log("✅ Response: ${response.data}");

  //     return response.data;
  //   } catch (e) {
  //     log("================Get Jobs Error==============");

  //     if (e is DioException) {
  //       log("❌ Status Code: ${e.response?.statusCode}");
  //       log("❌ Response: ${e.response?.data}");
  //       throw ApiException(failure: ServerFailure.serverError(e));
  //     }

  //     log("❌ Unknown Error: $e");
  //     throw ApiException(failure: Failure(message: 'Unknown Failure'));
  //   }
  // }
}
