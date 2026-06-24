// data/providers/home_page/jobs/jobs_list_provider.dart
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:ezzalarab/constants/app_urls.dart';
import 'package:ezzalarab/core/classes/dio_helper.dart';
import 'package:ezzalarab/core/classes/failure.dart';

class JobsListProvider {
  JobsListProvider();

  Future<Map<String, dynamic>> getJobs({
    String? status,
    int page = 1,
    int perPage = 5,
    bool skipCache = false,
  }) async {
    try {
      log("================Get Jobs Request==============");
      log("🔗 URL: ${AppLinks.getVendorJobs}");

      Map<String, dynamic> queryParams = {'page': page, 'per_page': perPage};
      if (status != null && status.isNotEmpty) {
        queryParams['status'] = status;
      }

      log("📋 Query Params: $queryParams");

      final Response response = await DioHelper.dio.get(
        AppLinks.getVendorJobs,
        queryParameters: queryParams,
        options: Options(
          // إذا كان skipCache = true، تجاهل أي cache
          extra: {'skipCache': skipCache},
          // أضف headers بتاعة no-cache
          headers:
              skipCache
                  ? {
                    'Cache-Control': 'no-cache, no-store, must-revalidate',
                    'Pragma': 'no-cache',
                  }
                  : null,
        ),
      );

      log("================Get Jobs Success==============");
      log("✅ Status Code: ${response.statusCode}");
      log("✅ Response: ${response.data}");

      return response.data;
    } catch (e) {
      log("================Get Jobs Error==============");

      if (e is DioException) {
        log("❌ Status Code: ${e.response?.statusCode}");
        log("❌ Response: ${e.response?.data}");
        throw ApiException(failure: ServerFailure.serverError(e));
      }

      log("❌ Unknown Error: $e");
      throw ApiException(failure: Failure(message: 'Failed to load jobs'));
    }
  }
}
