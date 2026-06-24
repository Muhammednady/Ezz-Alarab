import 'package:dio/dio.dart';
import 'package:ezzalarab/data/models/home_page/home/categories_list_model.dart';
import 'package:ezzalarab/data/models/home_page/home/states.dart';

import '../providers/list_own_business.dart';
import 'package:rename/platform_file_editors/abs_platform_file_editor.dart';

class ListOwnBusinessRepository {
  ListOwnBusinessRepository({required this.listOwnBusinessProvider});
  ListOwnBusinessProvider listOwnBusinessProvider;

  Future<dynamic> sendListOwnBusiness({required Map data}) async {
    try {
      final result = await listOwnBusinessProvider.sendListOwnBusiness(
        data: data,
      );
      return result;
    } catch (e) {
      logger.e("=============sendListOwnBusiness=====================");
      logger.e(e.toString());
      throw e;
    }
  }

  Future<CategoriesModel> getCategories() async {
    try {
      final result = await listOwnBusinessProvider.getCategories();
      return CategoriesModel.fromJson(result);
    } catch (e) {
      throw e;
    }
  }

  Future<StatesModel> getStates() async {
    try {
      final result = await listOwnBusinessProvider.getStates();
      return StatesModel.fromJson(result);
    } catch (e) {
      throw e;
    }
  }

  Future<List<String>> getLanguages() async {
    try {
      final result = await listOwnBusinessProvider.getLanguages();
      return result;
    } catch (e) {
      throw e;
    }
  }

  Future<Map<String, dynamic>> submitBusiness(FormData data) async {
    try {
      final result = await listOwnBusinessProvider.submitBusiness(data);
      return result;
    } catch (e) {
      throw e;
    }
  }

  Future<void> addBusinessFirstStep(FormData data) async {
    try {
      final result = await listOwnBusinessProvider.addBusinessFirstStep(data);
      return result;
    } catch (e) {
      throw e;
    }
  }

  Future<void> addBusinessSecondStep(Map data) async {
    try {
      final result = await listOwnBusinessProvider.addBusinessSecondStep(data);
      return result;
    } catch (e) {
      throw e;
    }
  }

  switchBusiness(int businessId) {}
}
