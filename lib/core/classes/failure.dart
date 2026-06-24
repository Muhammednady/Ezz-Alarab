import 'dart:developer';

import 'package:dio/dio.dart';

class Failure {
  Failure({required this.message});
  String message;
}

class ServerFailure extends Failure {
  ServerFailure({required super.message});

  factory ServerFailure.serverError(DioException e) {
    log('DioException Type: ${e.type}');
    log('DioException Message: ${e.message}');
    log('DioException Response: ${e.response?.data}');

    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return ServerFailure(
          message:
              'Connection timeout. Please check your internet and try again',
        );
      case DioExceptionType.sendTimeout:
        return ServerFailure(message: 'Send timeout. Please try again');
      case DioExceptionType.receiveTimeout:
        return ServerFailure(message: 'Receive timeout. Please try again');
      case DioExceptionType.badCertificate:
        return ServerFailure(
          message: 'Security certificate error. Please contact support',
        );
      case DioExceptionType.badResponse:
        return ServerFailure.fromCode(e.response?.statusCode, e.response?.data);
      case DioExceptionType.cancel:
        return ServerFailure(message: 'Request cancelled');
      case DioExceptionType.connectionError:
        return ServerFailure(
          message:
              'Cannot connect to server. Please check your internet connection',
        );
      case DioExceptionType.unknown:
        if (e.message?.contains('SocketException') ?? false) {
          return ServerFailure(
            message:
                'No internet connection. Please check your connection and try again',
          );
        }
        return ServerFailure(
          message: 'An unexpected error occurred. Please try again',
        );
    }
  }

  factory ServerFailure.fromCode(int? code, dynamic response) {
    log('HTTP Status Code: $code');
    log('Response Data: $response');

    switch (code) {
      case 400:
        return ServerFailure(
          message:
              response != null && response['message'] != null
                  ? '${response['message']}'
                  : 'Bad request. Please check your input',
        );
      case 401:
        return ServerFailure(
          message:
              response != null && response['message'] != null
                  ? '${response['message']}'
                  : 'Unauthorized. Please login again',
        );
      case 403:
        return ServerFailure(
          message:
              response != null && response['message'] != null
                  ? '${response['message']}'
                  : 'Forbidden. You don\'t have permission',
        );
      case 404:
        return ServerFailure(message: 'Resource not found');
      case 408:
        return ServerFailure(message: 'Request timeout. Please try again');
      case 409:
        return ServerFailure(message: 'Data conflict');
      case 422: //Unprocessable Entity
        return ServerFailure(
          message:
              response != null && response['message'] != null
                  ? '${response['message']}'
                  : 'Invalid data',
        );
      case 500:
        return ServerFailure(
          message: 'Internal server error. Please try again later',
        );
      case 502:
        return ServerFailure(message: 'Server unavailable. Please try again');
      case 503:
        return ServerFailure(message: 'Service unavailable. Please try again');
      default:
        return ServerFailure(
          message:
              response != null && response['message'] != null
                  ? '${response['message']}'
                  : 'Something went wrong. Please try again',
        );
    }
  }
}

class ApiException implements Exception {
  final Failure failure;

  ApiException({required this.failure});

  @override
  String toString() {
    return failure.message;
  }
}


