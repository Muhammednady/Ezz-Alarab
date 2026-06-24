import 'package:dio/dio.dart';
import '../../constants/app_urls.dart';
import '../../core/classes/dio_helper.dart';
import '../../core/classes/failure.dart';
import 'package:rename/platform_file_editors/abs_platform_file_editor.dart';

class ServicesFilterProvider {
  ServicesFilterProvider();

  Future<Map<String, dynamic>> getServicesFilter({
    required int pageNo,
    required int? state,
    required int? rating,
    required int? categoryId,
    int? perPage,
  }) async {
    try {
       Map<String, dynamic> queryParams = {
        "per_page": perPage ?? 20,
        "page": pageNo,
        "state": state,
        "rating": rating,
        "category_id": categoryId,
      };

      // Remove all null values automatically
      queryParams.removeWhere((key, value) => value == null);

      final Response response = await DioHelper.dio.get(
        AppLinks.services,
        queryParameters: queryParams,
      );
      logger.e("================ServicesFilter==============");
      logger.e(response.data);

      return response.data;
    } catch (e) {
      logger.e("===========services=====Error==============");
      logger.e(e);
      if (e is DioException) {
        throw ApiException(failure: ServerFailure.serverError(e));
      }
      throw ApiException(failure: Failure(message: 'Unknown Failure'));
    }
  }
}
