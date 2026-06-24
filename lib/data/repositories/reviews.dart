import '../providers/reviews.dart';
import '../models/review_model.dart';
import 'package:rename/platform_file_editors/abs_platform_file_editor.dart';

class ReviewsRepository {
  ReviewsRepository({required this.reviewsProvider});
  ReviewsProvider reviewsProvider;

  Future<Map<String, dynamic>> addReview({
    required String id,
    required Map data,
  }) async {
    try {
      logger.e("=============addReview Repository=====================");
      logger.e("ID: $id");
      logger.e("Data: $data");

      final result = await reviewsProvider.addReview(id: id, data: data);

      logger.e("=============addReview Result=====================");
      logger.e(result);

      return Map.from(result);
    } catch (e) {
      logger.e("=============addReview Repository Error=====================");
      logger.e("Error Type: ${e.runtimeType}");
      logger.e(e.toString());
      rethrow; // إعادة رمي الخطأ بدلاً من throw e
    }
  }

  Future<Map<String, dynamic>> updateReview({
    required int reviewID,
    required Map data,
  }) async {
    try {
      logger.e("=============updateReview Repository=====================");
      logger.e("Review ID: $reviewID");
      logger.e("Data: $data");

      final result = await reviewsProvider.updateReview(
        reviewID: reviewID,
        data: data,
      );

      logger.e("=============updateReview Result=====================");
      logger.e(result);

      return Map.from(result);
    } catch (e) {
      logger.e(
        "=============updateReview Repository Error=====================",
      );
      logger.e("Error Type: ${e.runtimeType}");
      logger.e(e.toString());
      rethrow;
    }
  }

  Future<Map<String, dynamic>> deleteReview({
    required int reviewID,
    required Map data,
  }) async {
    try {
      logger.e("=============deleteReview Repository=====================");
      logger.e("Review ID: $reviewID");
      logger.e("Data: $data");

      final result = await reviewsProvider.deleteReview(
        reviewID: reviewID,
        data: data,
      );

      logger.e("=============deleteReview Result=====================");
      logger.e(result);

      return Map.from(result);
    } catch (e) {
      logger.e(
        "=============deleteReview Repository Error=====================",
      );
      logger.e("Error Type: ${e.runtimeType}");
      logger.e(e.toString());
      rethrow;
    }
  }

  Future<ReviewResponseModel> getReviews({
    required String vendorId,
    int page = 1,
    int perPage = 10,
    int isMine = 0,
  }) async {
    try {
      logger.e("=============getReviews Repository=====================");
      logger.e("Vendor ID: $vendorId");
      logger.e("Page: $page");
      logger.e("Per Page: $perPage");
      logger.e("Is Mine: $isMine");

      final result = await reviewsProvider.getReviews(
        vendorId: vendorId,
        page: page,
        perPage: perPage,
        isMine: isMine,
      );

      logger.e(
        "=============getReviews Repository Success=====================",
      );
      logger.e("Reviews loaded: ${result.review?.items?.length ?? 0}");

      return result;
    } catch (e) {
      logger.e("=============getReviews Repository Error=====================");
      logger.e("Error Type: ${e.runtimeType}");
      logger.e("Error Details: $e");

      // إعادة رمي الخطأ للـ Cubit
      rethrow;
    }
  }
}
