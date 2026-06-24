// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:bloc/bloc.dart';
import 'package:ezzalarab/data/models/home_page/home/favorites.dart';
import 'package:meta/meta.dart';

import 'package:ezzalarab/core/classes/failure.dart';
import 'package:ezzalarab/data/repositories/home_page/favorites.dart';

part 'favorite_state.dart';

class FavoriteCubit extends Cubit<FavoriteState> {
  FavoritesRepository favoritesRepository;
  FavoriteCubit(this.favoritesRepository) : super(FavoriteState(category: 0));

  final localServices = [
    "all_categories",
    "resturants",
    'grocery',
    'sweets',
    'lawyer',
    'hair_salons',
    'insurance',
    'body_shop',
    'barber',
  ];

  void changeCategory(int category) {
    emit(FavoriteState(category: category));
  }

  void getFavorites({int? categoryId}) async {
    try {
      emit(GetFavoritesLoadingState(category: state.category));
      final result = await favoritesRepository.getFavorites(categoryId:categoryId);
      emit(
        GetFavoritesSuccessState(
          services: result.data ?? [],
          category: state.category,
        ),
      );
    } on ApiException catch (e) {
      emit(
        GetFavoritesFailureState(
          category: state.category,
          message: e.failure.message,
        ),
      );
    }
  }

  void addFavorite(int id) async {
    try {
      emit(AddFavoritesLoadingState(category: state.category));
      final result = await favoritesRepository.addFavorite(id);
      emit(
        AddFavoritesSuccessState(
          category: state.category,
          message: result["message"],
        ),
      );
    } on ApiException catch (e) {
      emit(
        AddFavoritesFailureState(
          category: state.category,
          message: e.failure.message,
        ),
      );
    }
  }

  void deleteFavorite(int id) async {
    try {
      emit(DeleteFavoritesLoadingState(category: state.category));
      final result = await favoritesRepository.deleteFavorite(id);
      emit(
        DeleteFavoritesSuccessState(
          category: state.category,
          message: result["message"],
        ),
      );
    } on ApiException catch (e) {
      emit(
        DeleteFavoritesFailureState(
          category: state.category,
          message: e.failure.message,
        ),
      );
    }
  }

  void checkFavorite(int id) async {
    try {
      emit(CheckFavoritesLoadingState(category: state.category));
      final result = await favoritesRepository.checkFavorite(id);
      emit(
        CheckFavoritesSuccessState(
          category: state.category,
          isInFavorites: result["is_favorite"],
        ),
      );
    } on ApiException catch (e) {
      emit(
        CheckFavoritesFailureState(
          category: state.category,
          message: e.failure.message,
        ),
      );
    }
  }
}
