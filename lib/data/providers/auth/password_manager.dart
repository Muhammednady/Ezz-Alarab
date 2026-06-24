import 'package:dio/dio.dart';
import '../../../constants/app_urls.dart';
import '../../../core/classes/dio_helper.dart';
import '../../../core/classes/failure.dart';
import 'package:rename/platform_file_editors/abs_platform_file_editor.dart';

class PasswordManagerProvider {
  PasswordManagerProvider() {}

    changePassword({required Map data}) async {
    try {
      final Response response = await DioHelper.dio.put(
        AppLinks.changePassword,
        data: data,
      );
      logger.e("================result==============");
      logger.e(response.data);

      if (response.data is List) {
        return {"message": "Password changed successfully"};
      }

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

  Future<Map<String, dynamic>> sociallogIn({required Map data}) async {
    try {
      final Response response = await DioHelper.dio.post(
        AppLinks.socialLogin,
        data: data,
      );
      logger.e("================sociallogIn----result==============");
      logger.e(response.data);

      return response.data;
    } catch (e) {
      logger.e("======================Error==================");
      logger.e(e);
      if (e is DioException) {
        throw ApiException(failure: ServerFailure.serverError(e));
      }
      throw ApiException(failure: Failure(message: 'Unknown Failure'));
    }
  }

  Future deleteAccount({required String password}) async {
    try {
      final Response response = await DioHelper.dio.delete(
        AppLinks.deleteAccount,
        data: {
          "password":password
        },
      );
      logger.e("================deleteAccount----result==============");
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
