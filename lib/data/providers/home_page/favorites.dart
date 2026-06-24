import 'package:dio/dio.dart';
import '../../../constants/app_urls.dart';
import '../../../core/classes/dio_helper.dart';
import '../../../core/classes/failure.dart';
import 'package:rename/platform_file_editors/abs_platform_file_editor.dart';

class FavoritesProvider {
  FavoritesProvider();

  Future<Map<String, dynamic>> getFavorites({int? categoryId}) async {
    try {
      Response? response;
      if (categoryId == null ||categoryId == 0) {
        response = await DioHelper.dio.get(AppLinks.favorites);
      } else {
        response = await DioHelper.dio.get(
          AppLinks.favorites,
          queryParameters: {"category_id": categoryId},
        );
      }

      logger.e("================favorites==============");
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

  Future addFavorite(int id) async {
    try {
      final Response response = await DioHelper.dio.post(
        "${AppLinks.favorites}/$id",
      );
      logger.e("================addfavorites==============");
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

  Future deleteFavorite(int id) async {
    try {
      final Response response = await DioHelper.dio.delete(
        "${AppLinks.favorites}/$id",
      );
      logger.e("================deletefavorites==============");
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

  ///favorites/check/1
  Future checkFavorite(int id) async {
    try {
      final Response response = await DioHelper.dio.get(
        "${AppLinks.favorites}/check/$id",
      );
      logger.e("================checkfavorites==============");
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
}
