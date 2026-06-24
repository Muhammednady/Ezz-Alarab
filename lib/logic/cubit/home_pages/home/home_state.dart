part of 'home_cubit.dart';

@immutable
sealed class HomeState {}

final class HomeInitial extends HomeState {}

final class GetCategoriesLoadingState extends HomeState {}

final class GetCategoriesSuccessState extends HomeState {
  final List<Categorry> categories;

  GetCategoriesSuccessState({required this.categories});
}

final class GetCategoriesFailureState extends HomeState {
  final String message;

  GetCategoriesFailureState({required this.message});
}


final class GetBannersLoadingState extends HomeState {}

final class GetBannersSuccessState extends HomeState {
  final List<Banner> banners;

  GetBannersSuccessState({required this.banners});
}

final class GetBannersFailureState extends HomeState {
  final String message;

  GetBannersFailureState({required this.message});
}


