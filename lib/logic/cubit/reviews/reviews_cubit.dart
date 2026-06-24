// reviews_cubit.dart
import 'package:bloc/bloc.dart';
import 'package:ezzalarab/core/classes/failure.dart';
import 'package:ezzalarab/data/repositories/reviews.dart';
import 'package:ezzalarab/data/models/review_model.dart';
part 'reviews_state.dart';

class ReviewsCubit extends Cubit<ReviewsState> {
  ReviewsRepository reviewRepository;
  ReviewsCubit(this.reviewRepository) : super(ReviewsState(rating: 1.0));

  void addReview({
    required double rating,
    required String name,
    required int id,
  }) async {
    try {
      emit(AddReviewLoadingState(rating: rating));

      Map<String, dynamic> data = {"rating": rating, "review": name};

      final result = await reviewRepository.addReview(
        data: data,
        id: id.toString(),
      );

      emit(AddReviewSuccessState(message: result["message"], rating: 1.0));
    } on ApiException catch (e) {
      emit(AddReviewFailureState(error: e.failure.message, rating: rating));
    } catch (e) {
      emit(AddReviewFailureState(error: 'حدث خطأ غير متوقع', rating: rating));
    }
  }

  void updateReview({
    required int id,
    required int reviewID,
    required double rating,
    required String name,
  }) async {
    try {
      emit(UpdateReviewLoadingState(rating: state.rating));

      Map data = {"id": id, "rating": rating, "review": name};

      final result = await reviewRepository.updateReview(
        data: data,
        reviewID: reviewID,
      );

      emit(
        UpdateReviewSuccessState(
          message: result["message"],
          rating: state.rating,
        ),
      );
    } on ApiException catch (e) {
      emit(
        UpdateReviewFailureState(
          error: e.failure.message,
          rating: state.rating,
        ),
      );
    } catch (e) {
      emit(
        UpdateReviewFailureState(
          error: 'حدث خطأ غير متوقع',
          rating: state.rating,
        ),
      );
    }
  }

  void deleteReview({
    required int id,
    required int reviewID,
    required double rating,
    required String name,
  }) async {
    try {
      emit(DeleteReviewLoadingState(rating: state.rating));

      Map data = {"id": id, "rating": rating, "review": name};

      final result = await reviewRepository.deleteReview(
        data: data,
        reviewID: reviewID,
      );

      emit(
        DeleteReviewSuccessState(
          message: result["message"],
          rating: state.rating,
        ),
      );
    } on ApiException catch (e) {
      emit(
        DeleteReviewFailureState(
          error: e.failure.message,
          rating: state.rating,
        ),
      );
    } catch (e) {
      emit(
        DeleteReviewFailureState(
          error: 'حدث خطأ غير متوقع',
          rating: state.rating,
        ),
      );
    }
  }

  void onRatingChanged(double rating) {
    // الحفاظ على الـ state الحالي ولكن تغيير الـ rating فقط
    if (state is GetReviewsSuccessState) {
      emit((state as GetReviewsSuccessState).copyWith(rating: rating));
    } else {
      emit(ReviewsState(rating: rating));
    }
  }

  void getReviews({
    required String vendorId,
    int page = 1,
    int perPage = 10,
    int isMine = 0,
  }) async {
    try {
      emit(GetReviewsLoadingState(rating: state.rating ?? 1.0));

      final result = await reviewRepository.getReviews(
        vendorId: vendorId,
        page: page,
        perPage: perPage,
        isMine: isMine,
      );

      emit(
        GetReviewsSuccessState(
          reviewResponse: result,
          rating: state.rating ?? 1.0,
        ),
      );
    } on ApiException catch (e) {
      emit(
        GetReviewsFailureState(
          error: e.failure.message,
          rating: state.rating ?? 1.0,
        ),
      );
    } catch (e) {
      emit(
        GetReviewsFailureState(
          error: 'حدث خطأ أثناء تحميل المراجعات',
          rating: state.rating ?? 1.0,
        ),
      );
    }
  }

  // إضافة method لإعادة تعيين الـ state
  void resetState() {
    emit(ReviewsState(rating: 1.0));
  }
}
