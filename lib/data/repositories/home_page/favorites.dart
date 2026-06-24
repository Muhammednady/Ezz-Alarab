import '../../models/home_page/home/favorites.dart';
import '../../providers/home_page/favorites.dart';

class FavoritesRepository {
  FavoritesRepository({required this.favoritesProvider});
  FavoritesProvider favoritesProvider;

  Future<FavoritesModel> getFavorites({int? categoryId}) async {
    try {
      final result = await favoritesProvider.getFavorites(categoryId:categoryId);
      return FavoritesModel.fromJson(result);
    } catch (e) {
      throw e;
    }
  }

  Future<Map<String, dynamic>> addFavorite(int id) async {
    try {
      final result = await favoritesProvider.addFavorite(id);
      return Map.from(result);
    } catch (e) {
      throw e;
    }
  }

  Future<Map<String, dynamic>> deleteFavorite(int id) async {
    try {
      final result = await favoritesProvider.deleteFavorite(id);
      return Map.from(result);
    } catch (e) {
      throw e;
    }
  }

    Future<Map<String, dynamic>> checkFavorite(int id) async {
    try {
      final result = await favoritesProvider.checkFavorite(id);
      return Map.from(result);
    } catch (e) {
      throw e;
    }
  }
}
