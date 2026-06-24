import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import '../classes/failure.dart';
import '../localizations/app_localizations.dart';

String translateLang(BuildContext context, String key) {
  return AppLocalizations.of(context)!.translate(key);
}


 ApiException catchException(e) {
  if (e is DioException) {
    return  ApiException(failure: ServerFailure.serverError(e));
  }
  return  ApiException(failure: Failure(message: 'Unknown Failure'));
}
