import 'dart:developer';
import 'package:dio/dio.dart';
import '../../constants/app_urls.dart';
import '../../core/classes/dio_helper.dart';
import '../../core/classes/failure.dart';
import '../models/review_model.dart';
import 'package:rename/platform_file_editors/abs_platform_file_editor.dart';

class ReviewsProvider {
  ReviewsProvider();

  Future<Map<String, dynamic>> addReview({
    required Map data,
    required String id,
  }) async {
    try {
      log("==================================================");
      log(data.toString());
      log(AppLinks.createReviewLink(id));

      final Response response = await DioHelper.dio.post(
        AppLinks.createReviewLink(id),
        data: data,
      );

      logger.e("================addReview==============");
      logger.e(response.data);

      return response.data;
    } catch (e) {
      logger.e("================Error addReview==============");
      logger.e(e);
      if (e is DioException) {
        logger.e("DioException Response: ${e.response?.data}");
        logger.e("DioException Status: ${e.response?.statusCode}");
        throw ApiException(failure: ServerFailure.serverError(e));
      }
      throw ApiException(
        failure: Failure(message: 'Unknown Failure in addReview'),
      );
    }
  }

  Future<Map<String, dynamic>> updateReview({
    required Map data,
    required int reviewID,
  }) async {
    try {
      final Response response = await DioHelper.dio.put(
        "${AppLinks.createReviewLink(data["id"].toString())}/$reviewID",
        data: data..remove("id"),
      );

      logger.e("================updateReview==============");
      logger.e(response.data);

      return response.data;
    } catch (e) {
      logger.e("================Error updateReview==============");
      logger.e(e);
      if (e is DioException) {
        logger.e("DioException Response: ${e.response?.data}");
        throw ApiException(failure: ServerFailure.serverError(e));
      }
      throw ApiException(
        failure: Failure(message: 'Unknown Failure in updateReview'),
      );
    }
  }

  Future<Map<String, dynamic>> deleteReview({
    required Map data,
    required int reviewID,
  }) async {
    try {
      final Response response = await DioHelper.dio.delete(
        '${AppLinks.createReviewLink(data["id"].toString())}/$reviewID',
        data: data..remove("id"),
      );

      logger.e("================deleteReview==============");
      logger.e(response.data);

      return response.data;
    } catch (e) {
      logger.e("================Error deleteReview==============");
      logger.e(e);
      if (e is DioException) {
        logger.e("DioException Response: ${e.response?.data}");
        throw ApiException(failure: ServerFailure.serverError(e));
      }
      throw ApiException(
        failure: Failure(message: 'Unknown Failure in deleteReview'),
      );
    }
  }

  Future<ReviewResponseModel> getReviews({
    required String vendorId,
    int page = 1,
    int perPage = 10,
    int isMine = 0,
  }) async {
    try {
      final String url =
          '${AppLinks.createReviewLink(vendorId)}?page=$page&per_page=$perPage&is_mine=$isMine';

      logger.e("================getReviews URL==============");
      logger.e(url);

      final Response response = await DioHelper.dio.get(url);

      logger.e("================getReviews Response==============");
      logger.e("Status Code: ${response.statusCode}");
      logger.e("Response Data: ${response.data}");

      // التحقق من أن الـ response ليس null
      if (response.data == null) {
        logger.e("Response data is null!");
        throw ApiException(
          failure: Failure(message: 'لا توجد بيانات من الخادم'),
        );
      }

      // محاولة parse الـ response مع معالجة أفضل للأخطاء
      try {
        logger.e("================Attempting to Parse==============");
        logger.e("Response type: ${response.data.runtimeType}");

        // طباعة sample من الـ data
        if (response.data is Map &&
            (response.data as Map).containsKey('review')) {
          final reviewData = (response.data as Map)['review'];
          if (reviewData is Map && (reviewData).containsKey('data')) {
            final items = (reviewData)['data'];
            if (items is List && items.isNotEmpty) {
              logger.e("First item sample: ${items.first}");
            }
          }
        }

        final reviewResponse = ReviewResponseModel.fromJson(response.data);
        logger.e("================Parsed Successfully==============");
        logger.e("Review Count: ${reviewResponse.review?.items?.length ?? 0}");

        // التحقق من أن البيانات تم parse بشكل صحيح
        if (reviewResponse.review?.items != null) {
          for (var item in reviewResponse.review!.items!) {
            logger.e(
              "Review #${item.id}: rating=${item.rating}, user=${item.user?.name}",
            );
          }
        }

        return reviewResponse;
      } catch (parseError, stackTrace) {
        logger.e("================Parse Error==============");
        logger.e("Parse Error Type: ${parseError.runtimeType}");
        logger.e("Parse Error: $parseError");
        logger.e("Stack Trace: $stackTrace");
        logger.e("Response Structure: ${response.data.runtimeType}");
        logger.e("Response Data: ${response.data}");

        // إعادة رمي خطأ أكثر وضوحاً
        throw ApiException(
          failure: Failure(
            message:
                'خطأ في معالجة البيانات من الخادم: ${parseError.toString()}',
          ),
        );
      }
    } catch (e) {
      logger.e("================Error getReviews==============");
      logger.e("Error Type: ${e.runtimeType}");
      logger.e("Error: $e");

      if (e is DioException) {
        logger.e("DioException Type: ${e.type}");
        logger.e("DioException Message: ${e.message}");
        logger.e("DioException Response: ${e.response?.data}");
        logger.e("DioException Status Code: ${e.response?.statusCode}");

        // معالجة أنواع مختلفة من الأخطاء
        if (e.type == DioExceptionType.connectionTimeout ||
            e.type == DioExceptionType.receiveTimeout) {
          throw ApiException(
            failure: Failure(message: 'انتهت مهلة الاتصال بالخادم'),
          );
        } else if (e.type == DioExceptionType.connectionError) {
          throw ApiException(
            failure: Failure(message: 'خطأ في الاتصال بالإنترنت'),
          );
        } else if (e.response?.statusCode == 404) {
          throw ApiException(
            failure: Failure(message: 'الصفحة المطلوبة غير موجودة'),
          );
        } else if (e.response?.statusCode == 401) {
          throw ApiException(
            failure: Failure(message: 'يجب تسجيل الدخول أولاً'),
          );
        }

        throw ApiException(failure: ServerFailure.serverError(e));
      }

      // إذا كان الخطأ ApiException بالفعل، نعيد رميه
      if (e is ApiException) {
        rethrow;
      }

      // أي خطأ آخر
      throw ApiException(
        failure: Failure(message: 'حدث خطأ غير متوقع: ${e.toString()}'),
      );
    }
  }
}
