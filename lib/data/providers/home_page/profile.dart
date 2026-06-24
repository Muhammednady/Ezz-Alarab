import 'package:dio/dio.dart';
import '../../../constants/app_urls.dart';
import '../../../core/classes/dio_helper.dart';
import '../../../core/classes/failure.dart';
import 'package:rename/platform_file_editors/abs_platform_file_editor.dart';

class ProfileProvider {
  ProfileProvider();

  Future<Map<String, dynamic>> logout() async {
    try {
      final Response response = await DioHelper.dio.get(
        AppLinks.logout,
      );
      logger.e("================result==============");
      logger.e(response.data);

        return response.data; 
     
    }catch (e) {
      logger.e("================Error==============");
      logger.e(e);
      if (e is DioException) {
        throw ApiException(failure: ServerFailure.serverError(e));
      }
      throw ApiException(failure: Failure(message: 'Unknown Failure'));
  
    }
  }
}