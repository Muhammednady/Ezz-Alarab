// data/providers/business/business_provider.dart
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:ezzalarab/constants/app_urls.dart';
import 'package:ezzalarab/core/classes/dio_helper.dart';
import 'package:ezzalarab/core/classes/failure.dart';

class BusinessProvider {
  BusinessProvider();

  Future<Map<String, dynamic>> getBusinessAccounts({int page = 1}) async {
    try {
      log("================Get Business Accounts Request==============");
      log("🔗 URL: ${AppLinks.getBusinessAccounts}");
      log("📋 Page: $page");

      final Response response = await DioHelper.dio.get(
        AppLinks.getBusinessAccounts,
        queryParameters: {'page': page},
      );

      log("================Get Business Accounts Success==============");
      log("✅ Status Code: ${response.statusCode}");
      log("✅ Total: ${response.data['vendors']?['items']}");

      return response.data;
    } catch (e) {
      log("================Get Business Accounts Error==============");

      if (e is DioException) {
        log("❌ Status Code: ${e.response?.statusCode}");
        log("❌ Response: ${e.response?.data}");
        throw ApiException(failure: ServerFailure.serverError(e));
      }

      log("❌ Unknown Error: $e");
      throw ApiException(
        failure: Failure(message: 'Failed to load business accounts'),
      );
    }
  }

  Future<Map<String, dynamic>> switchBusiness({required int businessId}) async {
    try {
      log("================Switch Business Request==============");
      log("🔗 URL: ${AppLinks.switchBusiness(businessId)}");
      log("📋 Business ID: $businessId");

      final Response response = await DioHelper.dio.get(
        AppLinks.switchBusiness(businessId),
      );

      log("================Switch Business Success==============");
      log("✅ Status Code: ${response.statusCode}");
      log("✅ Message: ${response.data['message']}");

      return response.data;
    } catch (e) {
      log("================Switch Business Error==============");

      if (e is DioException) {
        log("❌ Status Code: ${e.response?.statusCode}");
        log("❌ Response: ${e.response?.data}");
        throw ApiException(failure: ServerFailure.serverError(e));
      }

      log("❌ Unknown Error: $e");
      throw ApiException(
        failure: Failure(message: 'Failed to switch business'),
      );
    }
  }

  Future<Map<String, dynamic>> switchToUser() async {
    try {
      log("================Switch To User Request==============");
      log("🔗 URL: ${AppLinks.switchToUser}");

      final Response response = await DioHelper.dio.get(AppLinks.switchToUser);

      log("================Switch To User Success==============");
      log("✅ Status Code: ${response.statusCode}");
      log("✅ Message: ${response.data['message']}");

      return response.data;
    } catch (e) {
      log("================Switch To User Error==============");

      if (e is DioException) {
        log("❌ Status Code: ${e.response?.statusCode}");
        log("❌ Response: ${e.response?.data}");
        throw ApiException(failure: ServerFailure.serverError(e));
      }

      log("❌ Unknown Error: $e");
      throw ApiException(
        failure: Failure(message: 'Failed to switch to user mode'),
      );
    }
  }

  Future<Map<String, dynamic>> logout() async {
    try {
      log("================Logout Request==============");
      log("🔗 URL: ${AppLinks.logout}");

      final Response response = await DioHelper.dio.get(AppLinks.logout);

      log("================Logout Success==============");
      log("✅ Status Code: ${response.statusCode}");
      log("✅ Message: ${response.data['message']}");

      return response.data;
    } catch (e) {
      log("================Logout Error==============");

      if (e is DioException) {
        log("❌ Status Code: ${e.response?.statusCode}");
        log("❌ Response: ${e.response?.data}");
        throw ApiException(failure: ServerFailure.serverError(e));
      }

      log("❌ Unknown Error: $e");
      throw ApiException(failure: Failure(message: 'Failed to logout'));
    }
  }
}
