import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:ezzalarab/constants/app_urls.dart';
import 'package:ezzalarab/core/classes/dio_helper.dart';
import 'package:ezzalarab/core/classes/failure.dart';

class JobApplicationProvider {
  JobApplicationProvider();

  Future<Map<String, dynamic>> acceptApplication({
    required int applicantId,
  }) async {
    try {
      log("================Accept Application Request==============");
      log("🔗 URL: ${AppLinks.vendorAcceptApplication}/$applicantId/accept");

      final Response response = await DioHelper.dio.get(
        "${AppLinks.vendorAcceptApplication}/$applicantId/accept",
      );

      log("================Accept Application Success==============");
      log("✅ Status Code: ${response.statusCode}");
      log("✅ Message: ${response.data['message']}");

      return response.data;
    } catch (e) {
      log("================Accept Application Error==============");

      if (e is DioException) {
        log("❌ Status Code: ${e.response?.statusCode}");
        log("❌ Response: ${e.response?.data}");
        throw ApiException(failure: ServerFailure.serverError(e));
      }

      log("❌ Unknown Error: $e");
      throw ApiException(
        failure: Failure(message: 'Failed to accept application'),
      );
    }
  }

  Future<Map<String, dynamic>> rejectApplication({
    required int applicantId,
  }) async {
    try {
      log("================Accept Application Request==============");
      log("🔗 URL: ${AppLinks.vendorAcceptApplication}/$applicantId/reject");

      final Response response = await DioHelper.dio.get(
        "${AppLinks.vendorAcceptApplication}/$applicantId/reject",
      );

      log("================reject Application Success==============");
      log("✅ Status Code: ${response.statusCode}");
      log("✅ Message: ${response.data['message']}");

      return response.data;
    } catch (e) {
      log("================reject Application Error==============");

      if (e is DioException) {
        log("❌ Status Code: ${e.response?.statusCode}");
        log("❌ Response: ${e.response?.data}");
        throw ApiException(failure: ServerFailure.serverError(e));
      }

      log("❌ Unknown Error: $e");
      throw ApiException(
        failure: Failure(message: 'Failed to reject application'),
      );
    }
  }
}
