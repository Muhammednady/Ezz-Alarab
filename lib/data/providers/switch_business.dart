import 'package:dio/dio.dart';
import '../../constants/app_urls.dart';
import '../../core/classes/dio_helper.dart';
import '../../core/classes/failure.dart';
import 'package:rename/platform_file_editors/abs_platform_file_editor.dart';

class SwitchBusinessProvider {
  SwitchBusinessProvider();

  Future<Map<String, dynamic>> switchBusiness(int businessId) async {
    try {
      final Response response = await DioHelper.dio.get(
        AppLinks.switchBusiness(businessId),
      );
      logger.e("================switchBusiness==============");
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

  Future<Map<String, dynamic>> getVendorBusiness() async {
    try {
      final Response response = await DioHelper.dio.get(
        AppLinks.vendorBusiness,
      );
      logger.e("================getVendorBusiness==============");
      logger.e(response.data);
      return response.data;
    } catch (e) {
      logger.e("=======================EErrorr======================");
      logger.e(e);
      if (e is DioException) {
        throw ApiException(failure: ServerFailure.serverError(e));
      }
      throw ApiException(failure: Failure(message: 'Unknown Failure'));
    }
  }

  Future<Map<String,dynamic>> switchUser() async {
    try {
      final Response response = await DioHelper.dio.get(
        AppLinks.switchToUser,
      );
      logger.e("================switchToUser==============");
      logger.e(response.data);
      return response.data;
    } catch (e) {
      logger.e("=======================EErrorr======================");
      logger.e(e);
      if (e is DioException) {
        throw ApiException(failure: ServerFailure.serverError(e));
      }
      throw ApiException(failure: Failure(message: 'Unknown Failure'));
    }
  }
}
