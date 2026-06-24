import '../models/home_page/home/categories_list_model.dart';
import '../models/home_page/home/states.dart';
import '../models/service_item.dart';
import '../models/services.dart';
import '../providers/services.dart';
import 'package:rename/platform_file_editors/abs_platform_file_editor.dart';

class ServicesRepository {
  ServicesRepository({required this.servicesProvider});
  ServicesProvider servicesProvider;

  Future<ServicesModel> getServices({
    required int pageNo,
    required int categoryId,
    String? keyword,
  }) async {
    try {
      final result = await servicesProvider.getServices(
        pageNo: pageNo,
        categoryId: categoryId,
        keyword: keyword,
      );
      return ServicesModel.fromJson(result);
    } catch (e) {
      logger.e("=============error=====================");
      logger.e(e.toString());
      throw e;
    }
  }

  Future<ServicesModel> getServicesWithClassification({
    required int pageNo,
    required String classification,
    int? perPage,
  }) async {
    try {
      final result = await servicesProvider.getServicesWithClassification(
        pageNo: pageNo,
        classification: classification,
      );
      return ServicesModel.fromJson(result);
    } catch (e) {
      logger.e("=============ServicesModel=====================");
      logger.e(e.toString());
      throw e;
    }
  }

  Future<ItemModel> getServiceItem(int itemNo) async {
    try {
      final result = await servicesProvider.getServiceItem(itemNo);
      return ItemModel.fromJson(result);
    } catch (e) {
      logger.e("=============ItemModel=====================");
      logger.e(e.toString());
      throw e;
    }
  }

  Future<CategoriesModel> getCategories() async {
    try {
      final result = await servicesProvider.getCategories();
      return CategoriesModel.fromJson(result);
    } catch (e) {
      throw e;
    }
  }

  Future<StatesModel> getStates() async {
    try {
      final result = await servicesProvider.getStates();
      return StatesModel.fromJson(result);
    } catch (e) {
      throw e;
    }
  }

  Future<List<String>> getClassifications() async {
    try {
      final result = await servicesProvider.getClassifications();
      return result;
    } catch (e) {
      throw e;
    }
  }
}
