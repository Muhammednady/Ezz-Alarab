import 'package:dio/dio.dart';
import '../../constants/app_urls.dart';
import '../../core/classes/dio_helper.dart';
import '../../core/classes/failure.dart';
import 'package:rename/platform_file_editors/abs_platform_file_editor.dart';

class ListOwnBusinessProvider {
  ListOwnBusinessProvider();

  Future<Map<String, dynamic>> sendListOwnBusiness({required Map data}) async {
    try {
      final Response response = await DioHelper.dio.post(
        AppLinks.list_own_business,
        data: data,
      );
      logger.e("================ListOwnBusiness==============");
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
      logger.e("================categories==============");
      logger.e(response.data);
      logger.e(
        "response.data.runtimeType =====>> ${response.data.runtimeType}",
      );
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
      logger.e("=============ListBusinessScreen===states==============");
      logger.e(response.data);
      final data = response.data;
      if (data is List) {
        return data.map((e) => Map<String, dynamic>.from(e)).toList();
      } else {
        throw ApiException(failure: Failure(message: 'Invalid data format'));
      }
    } catch (e) {
      logger.e("============ListBusinessScreen====Error==states============");
      logger.e(e);
      if (e is DioException) {
        throw ApiException(failure: ServerFailure.serverError(e));
      }
      throw ApiException(failure: Failure(message: 'Unknown Failure'));
    }
  }

  Future<List<String>> getLanguages() async {
    try {
      final Response response = await DioHelper.dio.get(AppLinks.languages);
      logger.e("=============ListBusinessScreen===states==============");
      logger.e(response.data);
      final data = response.data;
      if (data is List) {
        return data.map<String>((item) => item).toList();
      } else {
        throw ApiException(failure: Failure(message: 'Invalid data format'));
      }
    } catch (e) {
      logger.e("============languages====Error==states============");
      logger.e(e);
      if (e is DioException) {
        throw ApiException(failure: ServerFailure.serverError(e));
      }
      throw ApiException(failure: Failure(message: 'Unknown Failure'));
    }
  }

  Future<Map<String, dynamic>> submitBusiness(FormData data) async {
    try {
      final Response response = await DioHelper.dio.post(
        AppLinks.addBusinessFinalStep,
        data: data,
      );
      logger.e("=============submitBusiness=================");
      logger.e(response.data);
      return response.data;
    } catch (e) {
      if (e is DioException) {
        logger.e("================Error==============");
        logger.e(e.response!.data);
        throw ApiException(failure: ServerFailure.serverError(e));
      }
      throw ApiException(failure: Failure(message: 'Unknown Failure'));
    }
  }

  Future addBusinessFirstStep(FormData data) async {
    try {
      
      final Response response = await DioHelper.dio.post(
        AppLinks.addBusinessStepOne,
        data: data,
       // options: Options(headers: {'Content-Type': 'multipart/form-data'}),
      );
      logger.e("=============addBusinessStepOne=================");
      logger.e(response.data);
      return response.data;
    } catch (e) {
      if (e is DioException) {
        logger.e("================Error==============");
        logger.e(e.response!.data);
         logger.e(e.response!.statusCode);
        throw ApiException(failure: ServerFailure.serverError(e));
      }
      throw ApiException(failure: Failure(message: 'Unknown Failure'));
    }
  }

  Future addBusinessSecondStep(Map data) async {
    try {
      final Response response = await DioHelper.dio.post(
        AppLinks.addBusinessStepTwo,
        data: data,
      );
      logger.e("=============addBusinessStepTwo=================");
      logger.e(response.data);
      return response.data;
    } catch (e) {
      if (e is DioException) {
        logger.e("================Error==============");
        logger.e(e.response!.data);
        throw ApiException(failure: ServerFailure.serverError(e));
      }
      throw ApiException(failure: Failure(message: 'Unknown Failure'));
    }
  }
}
