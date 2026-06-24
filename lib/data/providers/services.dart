import 'package:dio/dio.dart';
import '../../constants/app_urls.dart';
import '../../core/classes/dio_helper.dart';
import '../../core/classes/failure.dart';
import 'package:rename/platform_file_editors/abs_platform_file_editor.dart';

class ServicesProvider {
  ServicesProvider();

  Future<Map<String, dynamic>> getServices({
    required int pageNo,
    required int categoryId,
    int? perPage = 30,
    String? keyword,
  }) async {
    try {
      final Response response = await DioHelper.dio.get(
        AppLinks.services,
        queryParameters:
            keyword == null
                ? categoryId == 0
                    ? {"per_page": perPage, "page": pageNo}
                    : {
                      "per_page": perPage,
                      "page": pageNo,
                      "category_id": categoryId,
                    }
                : categoryId == 0
                ? {"per_page": perPage, "page": pageNo, "search": keyword}
                : {
                  "per_page": perPage,
                  "page": pageNo,
                  "category_id": categoryId,
                  "search": keyword,
                },
        // ? {
        //   "per_page": perPage,
        //   "page": pageNo,
        //   "category_id": categoryId,
        // }
        // : {
        //   "per_page": perPage,
        //   "page": pageNo,
        //   "category_id": categoryId,
        //   "search": keyword,
        // },
      );
      logger.e("================services==============");
      logger.e(response.data);

      return response.data;
    } catch (e) {
      logger.e("================Error==============");
      logger.e(e);
      if (e is DioException) {
        throw ApiException(failure: ServerFailure.serverError(e));
      }
      throw ApiException(failure: Failure(message: 'Unknown Failure'));
    }
  }

  Future<Map<String, dynamic>> getServicesWithClassification({
    required int pageNo,
    required String classification,
    int? perPage = 20,
  }) async {
    try {
      final Response response = await DioHelper.dio.get(
        AppLinks.services,
        queryParameters: {
          "per_page": perPage,
          "page": pageNo,
          "classification": classification,
        },
      );
      logger.e("================services==============");
      logger.e(response.data);

      return response.data;
    } catch (e) {
      logger.e("================Error==============");
      logger.e(e);
      if (e is DioException) {
        throw ApiException(failure: ServerFailure.serverError(e));
      }
      throw ApiException(failure: Failure(message: 'Unknown Failure'));
    }
  }

  getServiceItem(int itemNo) async {
    try {
      final Response response = await DioHelper.dio.get(
        "${AppLinks.serviceItem}/$itemNo",
      );
      logger.e("================item==============");
      logger.e(response.data);

      return response.data;
    } catch (e) {
      logger.e("================Error==============");
      logger.e(e);
      if (e is DioException) {
        throw ApiException(failure: ServerFailure.serverError(e));
      }
      throw ApiException(failure: Failure(message: 'Unknown Failure'));
    }
  }

  Future<List<Map<String, dynamic>>> getCategories() async {
    try {
      final Response response = await DioHelper.dio.get(AppLinks.categories);
      // logger.e("================categories==============");
      // logger.e(response.data);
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
      // logger.e("================states==============");
      // logger.e(response.data);
      final data = response.data;
      if (data is List) {
        return data.map((e) => Map<String, dynamic>.from(e)).toList();
      } else {
        throw ApiException(failure: Failure(message: 'Invalid data format'));
      }
    } catch (e) {
      logger.e("================Error==states============");
      logger.e(e);
      if (e is DioException) {
        throw ApiException(failure: ServerFailure.serverError(e));
      }
      throw ApiException(failure: Failure(message: 'Unknown Failure'));
    }
  }

  Future<List<String>> getClassifications() async {
    try {
      final Response response = await DioHelper.dio.get(
        AppLinks.classifications,
      );
      // logger.e("================getClassifications==============");
      // logger.e(response.data);
      final data = response.data;
      if (data is List) {
        return data.map<String>((e) => e).toList();
      } else {
        throw ApiException(failure: Failure(message: 'Invalid data format'));
      }
    } catch (e) {
      logger.e("================Error==Classifications============");
      logger.e(e);
      if (e is DioException) {
        throw ApiException(failure: ServerFailure.serverError(e));
      }
      throw ApiException(failure: Failure(message: 'Unknown Failure'));
    }
  }
}
