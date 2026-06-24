import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:ezzalarab/constants/app_urls.dart';
import 'package:ezzalarab/core/classes/dio_helper.dart';
import 'package:ezzalarab/core/classes/failure.dart';

class LangugeProvider {
  LangugeProvider();

  Future<Map<String,dynamic>> changeLanguage(String langCode) async {
    try {
      final Response response = await DioHelper.dio.get(
        '${AppLinks.changeLangugae}/$langCode',
      );
      log("================changeLanguage==============");
      log(response.data.toString());
      return response.data as Map<String,dynamic>;
    } catch (e) {
      log("=======================EErrorr======================");
      log(e.toString());
      if (e is DioException) {
        throw ApiException(failure: ServerFailure.serverError(e));
      }
      throw ApiException(failure: Failure(message: 'Unknown Failure'));
    }
  }
}