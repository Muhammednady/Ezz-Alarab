import 'dart:developer';

import 'package:dio/dio.dart';
import '../../../constants/app_urls.dart';
import '../../../core/classes/dio_helper.dart';
import '../../../core/classes/failure.dart';
import 'package:rename/platform_file_editors/abs_platform_file_editor.dart';

class LoginProvider {
  LoginProvider() {}

  Future<Map<String, dynamic>> logIn({required Map data}) async {
    try {
      final Response response = await DioHelper.dio.post(
        AppLinks.logIn,
        data: data,
      );
      logger.e("================result==============");
      logger.e(response.data);

      return response.data;
    } catch (e) {
      logger.e("================Error==============");
      logger.e(e);

      if (e is DioException) {
        log(e.response!.data!.toString());
        throw ApiException(failure: ServerFailure.serverError(e));
      }
      throw ApiException(failure: Failure(message: 'Unknown Failure'));
    }
  }

  Future<Map<String, dynamic>> sociallogIn({required Map data}) async {
    try {
      final Response response = await DioHelper.dio.post(
        AppLinks.socialLogin,
        data: data,
      );
      logger.e(
        "================sociallogIn----result====${data['provider']}==========",
      );
      logger.e(response.data);

      return response.data;
    } catch (e) {
      logger.e("======================Error==================");
      logger.e(e);
      if (e is DioException) {
        logger.e(e.response!.data);
        throw ApiException(failure: ServerFailure.serverError(e));
      }
      throw ApiException(failure: Failure(message: 'Unknown Failure'));
    }
  }
}
