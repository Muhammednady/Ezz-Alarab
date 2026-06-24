import 'dart:developer';

import 'package:dio/dio.dart';
import '../../../constants/app_urls.dart';
import '../../../core/classes/dio_helper.dart';
import '../../../core/classes/failure.dart';
import 'package:rename/platform_file_editors/abs_platform_file_editor.dart';

class HomeProvider {
  HomeProvider();

  Future<List<Map<String, dynamic>>> getCategories() async {
    try {
      final Response response = await DioHelper.dio.get(AppLinks.categories);
      log("================categories==============");
      log(response.data.toString());

      final data = response.data;
      if (data is List) {
        return data.map((e) => Map<String, dynamic>.from(e)).toList();
      } else {
        throw ApiException(failure: Failure(message: 'Invalid data format'));
      }
    } catch (e) {
      logger.e("========categories========Error==============");
      logger.e(e);
      if (e is DioException) {
        throw ApiException(failure: ServerFailure.serverError(e));
      }
      throw ApiException(failure: Failure(message: 'Unknown Failure'));
    }
  }

  Future<Map<String, dynamic>> getBanners({required int pageNo}) async {
    try {
      final response = await DioHelper.dio.get(
        AppLinks.banners,
        queryParameters: {"page": pageNo},
      );
      logger.e("================banners==============");
      logger.e(response.data);

      return response.data;
    } catch (e) {
      logger.e("========banners========Error==============");
      logger.e(e);
      if (e is DioException) {
        throw ApiException(failure: ServerFailure.serverError(e));
      }
      throw ApiException(failure: Failure(message: 'Unknown Failure'));
    }
  }
}
