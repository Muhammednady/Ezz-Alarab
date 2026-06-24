part of 'favorite_cubit.dart';

@immutable
class FavoriteState {
  final int category;

  FavoriteState({required this.category});
}

class GetFavoritesLoadingState extends FavoriteState {
  GetFavoritesLoadingState({required super.category});
}

class GetFavoritesSuccessState extends FavoriteState {
  final List<Service> services;

  GetFavoritesSuccessState({required this.services, required super.category});
}

class GetFavoritesFailureState extends FavoriteState {
  final String message;
  GetFavoritesFailureState({required this.message, required super.category});
}

class AddFavoritesLoadingState extends FavoriteState {
  AddFavoritesLoadingState({required super.category});
}

class AddFavoritesSuccessState extends FavoriteState {
  AddFavoritesSuccessState({required super.category, required message});
}

class AddFavoritesFailureState extends FavoriteState {
  final String message;
  AddFavoritesFailureState({required this.message, required super.category});
}

class DeleteFavoritesLoadingState extends FavoriteState {
  DeleteFavoritesLoadingState({required super.category});
}

class DeleteFavoritesSuccessState extends FavoriteState {
  DeleteFavoritesSuccessState({required super.category, required message});
}

class DeleteFavoritesFailureState extends FavoriteState {
  final String message;
  DeleteFavoritesFailureState({required this.message, required super.category});
}

// check Favorite

class CheckFavoritesLoadingState extends FavoriteState {
  CheckFavoritesLoadingState({required super.category});
}

class CheckFavoritesSuccessState extends FavoriteState {
  final bool isInFavorites;
  CheckFavoritesSuccessState({
    required this.isInFavorites,
    required super.category,
  });
}

class CheckFavoritesFailureState extends FavoriteState {
  final String message;
  CheckFavoritesFailureState({required this.message, required super.category});
}
