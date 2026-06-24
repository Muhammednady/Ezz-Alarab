import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:rename/platform_file_editors/abs_platform_file_editor.dart';
import '../../../constants/app_urls.dart';
import '../../../core/classes/dio_helper.dart';
import '../../../core/classes/failure.dart';

class ForgetPasswordProvider {
  ForgetPasswordProvider() {}

  Future<Map<String, dynamic>> forgetPassword({required Map data}) async {
    try {
      final Response response = await DioHelper.dio.post(
        AppLinks.sentOtp,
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

}
