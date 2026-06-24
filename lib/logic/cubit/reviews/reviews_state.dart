part of 'reviews_cubit.dart';

class ReviewsState {
  final double? rating;

  ReviewsState({required this.rating});
}

//Add Review
final class AddReviewLoadingState extends ReviewsState {
  AddReviewLoadingState({required super.rating});
}

final class AddReviewSuccessState extends ReviewsState {
  final String message;

  AddReviewSuccessState({required this.message, required super.rating});
}

final class AddReviewFailureState extends ReviewsState {
  final String error;

  AddReviewFailureState({required this.error, required super.rating});
}

//Update Review
final class UpdateReviewLoadingState extends ReviewsState {
  UpdateReviewLoadingState({required super.rating});
}

final class UpdateReviewSuccessState extends ReviewsState {
  final String message;

  UpdateReviewSuccessState({required this.message, required super.rating});
}

final class UpdateReviewFailureState extends ReviewsState {
  final String error;

  UpdateReviewFailureState({required this.error, required super.rating});
}

//Delete Review
final class DeleteReviewLoadingState extends ReviewsState {
  DeleteReviewLoadingState({required super.rating});
}

final class DeleteReviewSuccessState extends ReviewsState {
  final String message;

  DeleteReviewSuccessState({required this.message, required super.rating});
}

final class DeleteReviewFailureState extends ReviewsState {
  final String error;

  DeleteReviewFailureState({required this.error, required super.rating});
}

//Get Reviews
class GetReviewsLoadingState extends ReviewsState {
  GetReviewsLoadingState({super.rating});
}

class GetReviewsSuccessState extends ReviewsState {
  final ReviewResponseModel reviewResponse;

  GetReviewsSuccessState({required this.reviewResponse, super.rating});

  GetReviewsSuccessState copyWith({
    double? rating,
    ReviewResponseModel? reviewResponse,
  }) {
    return GetReviewsSuccessState(
      reviewResponse: reviewResponse ?? this.reviewResponse,
      rating: rating ?? this.rating,
    );
  }
}

class GetReviewsFailureState extends ReviewsState {
  final String error;
  GetReviewsFailureState({required this.error, super.rating});
}
