import 'package:dio/dio.dart';
import '../../../constants/app_urls.dart';
import '../../../core/classes/dio_helper.dart';
import '../../../core/classes/failure.dart';
import 'package:rename/platform_file_editors/abs_platform_file_editor.dart';

class SignUpProvider {
  SignUpProvider() {}

  Future<Map<String, dynamic>> signUp({required Map data}) async {
    try {
      final Response response = await DioHelper.dio.post(
        AppLinks.signUp,
        data: data,
      );
      logger.e('============= signup=============================');
      logger.e(response.data);

      return response.data;
    } catch (e) {
       logger.e('============= error=============================');
      logger.e(e);
      if (e is DioException) {
        throw ApiException(failure: ServerFailure.serverError(e));
      }
      throw ApiException(failure: Failure(message: 'Unknown Failure'));
    }
  }
}
