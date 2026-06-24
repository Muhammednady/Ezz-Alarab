import '../models/services.dart';
import '../providers/services_filteration.dart';
import 'package:rename/platform_file_editors/abs_platform_file_editor.dart';

class ServicesFilterRepository {
  ServicesFilterRepository({required this.servicesFilterProvider});
  ServicesFilterProvider servicesFilterProvider;

  Future<ServicesModel> getServices({
    required int pageNo,
    int? perPage,
    required int? categoryId,
    required int? state,
    required int? rating,
  }) async {
    try {
      final result = await servicesFilterProvider.getServicesFilter(
        pageNo: pageNo,
        perPage: perPage ?? 20,
        state: state,
        rating: rating,
        categoryId: categoryId
      );
      return ServicesModel.fromJson(result);
    } catch (e) {
      logger.e("=============ServicesModel=====================");
      logger.e(e.toString());
      throw e;
    }
  }
}
