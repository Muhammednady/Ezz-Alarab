import 'package:ezzalarab/core/functions/translate.dart';
import 'package:flutter/material.dart';

enum ErrorMessageKeysAndCode { invalidLogInCredentialsKey }

enum InternetStatus { Wifi, Mobile }

enum DataSource {
  success,
  noContent,
  badRequest,
  forbidden,
  unauthorised,
  notFound,
  internetServerError,
  connectTimeout,
  connectionError,
  cancel,
  receiveTimeout,
  sendTimeout,
  cacheError,
  noInternetConnection,
  defaultError,
}

enum JobType {
  fullTime,
  partTime,
  contract;

  String get key {
    switch (this) {
      case JobType.fullTime:
        return 'full_time';
      case JobType.partTime:
        return 'part_time';
      case JobType.contract:
        return 'contract';
    }
  }

  String getDisplayName(BuildContext context) {
    switch (this) {
      case JobType.fullTime:
        return translateLang(context, 'Full_time');
      case JobType.partTime:
        return translateLang(context, 'Part_time');
      case JobType.contract:
        return translateLang(context, 'Contract');
    }
  }

  static JobType fromKey(String key) {
    return JobType.values.firstWhere((e) => e.key == key);
  }
}

enum JobLocationType {
  onsite,
  remote;

  String get key {
    switch (this) {
      case JobLocationType.onsite:
        return 'onsite';
      case JobLocationType.remote:
        return 'remote';
    }
  }

  String getDisplayName(BuildContext context) {
    switch (this) {
      case JobLocationType.onsite:
        return translateLang(context, 'On_site');
      case JobLocationType.remote:
        return translateLang(context, 'Remote');
    }
  }

  static JobLocationType fromKey(String key) {
    return JobLocationType.values.firstWhere((e) => e.key == key);
  }
}
