import 'package:dio/dio.dart';
import '../../constants/app_urls.dart';
import '../../core/classes/dio_helper.dart';
import '../../core/classes/failure.dart';
import 'package:rename/platform_file_editors/abs_platform_file_editor.dart';

class EditProfileProvider {
  EditProfileProvider();

  Future<Map<String, dynamic>> getProfileInfo() async {
    try {
      final Response response = await DioHelper.dio.post(
        AppLinks.profile,
        data: {"_method": "put"},
      );
      logger.e("================result==============");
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

  /// تحديث البيانات النصية (name, email, phone, password)
  Future<Map<String, dynamic>> updateProfileInfo(Map data) async {
    try {
      // إضافة _method=put للـ POST request
      data['_method'] = 'put';

      final Response response = await DioHelper.dio.post(
        AppLinks.profile,
        data: data,
      );
      logger.e("================updateProfileInfo==============");
      logger.e(response.data);

      return response.data;
    } catch (e) {
      logger.e("================Error==============");
      logger.e(e);
      if (e is DioException) {
        logger.e(e.response?.data);
        throw ApiException(failure: ServerFailure.serverError(e));
      }
      throw ApiException(failure: Failure(message: 'Unknown Failure'));
    }
  }

  /// تحديث الصورة (avatar)
  Future<Map<String, dynamic>> updateAvatar(FormData formData) async {
    try {
      // إضافة _method=put للـ FormData
      formData.fields.add(MapEntry('_method', 'put'));

      final Response response = await DioHelper.dio.post(
        AppLinks.profile,
        data: formData,
      );
      logger.e("================updateAvatar==============");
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

  /// تحديث الموقع (lat, lng)
  Future<Map<String, dynamic>> updateLocation(Map data) async {
    try {
      data['_method'] = 'put';

      final Response response = await DioHelper.dio.post(
        AppLinks.profile,
        data: data,
      );
      logger.e("================updateLocation==============");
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
