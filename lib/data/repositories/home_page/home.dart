import 'package:ezzalarab/data/models/banners_model.dart';

import '../../models/home_page/home/categories_list_model.dart';
import '../../providers/home_page/home.dart';

class HomeRepository {
  HomeRepository({required this.homeProvider});
  HomeProvider homeProvider;

  Future<CategoriesModel> getCategories() async {
    try {
      final result = await homeProvider.getCategories();
      return CategoriesModel.fromJson(result);
    } catch (e) {
      throw e;
    }
  }

  Future<BannersResponse> getBanners({required int page}) async {
    try {
      final result = await homeProvider.getBanners(pageNo: page);
      return BannersResponse.fromJson(result);
    } catch (e) {
      throw e;
    }
  }
}
