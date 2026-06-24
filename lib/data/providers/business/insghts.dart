import 'package:dio/dio.dart';
import 'package:ezzalarab/constants/app_urls.dart';
import 'package:ezzalarab/core/classes/dio_helper.dart';
import 'package:ezzalarab/core/classes/failure.dart';
import 'package:ezzalarab/data/models/business/insights.dart';
import 'package:rename/platform_file_editors/abs_platform_file_editor.dart';

class InsightsProvider {
  InsightsProvider();

  Future<InsightsModel> fetchBusinessInsights() async {
    try {
      logger.e("================fetchBusinessInsights==============");

      final Response response = await DioHelper.dio.get(
        AppLinks.vendorInsights,
      );

      logger.e("✅ Response Status Code: ${response.statusCode}");
      logger.e("✅ Response Data: ${response.data}");

      if (response.statusCode == 200 && response.data is Map<String, dynamic>) {
        return InsightsModel.fromJson(response.data);
      } else {
        throw ApiException(
          failure: Failure(message: 'Invalid response format'),
        );
      }
    } catch (e) {
      logger.e("================Error in fetchBusinessInsights==============");
      logger.e(e);

      if (e is DioException) {
        throw ApiException(failure: ServerFailure.serverError(e));
      }

      throw ApiException(failure: Failure(message: 'Unknown Failure'));
    }
  }
}
