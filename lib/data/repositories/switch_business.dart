import 'package:ezzalarab/data/models/vendor_business.dart';
import 'package:ezzalarab/data/providers/switch_business.dart';
import 'package:rename/platform_file_editors/abs_platform_file_editor.dart';

class SwitchBusinessRepository {
  final SwitchBusinessProvider switchBusinessProvider;

  SwitchBusinessRepository({required this.switchBusinessProvider});

  Future<Map<String, dynamic>> switchBusiness({required int businessId}) async {
    try {
      final result = await switchBusinessProvider.switchBusiness(businessId);
      return Map.from(result);
    } catch (e) {
      logger.e("=============SwitchBusinessModel=====================");
      logger.e(e.toString());
      throw e;
    }
  }

  Future<VendorBusinessesModel> getVendorBusiness() async {
    try {
      final result = await switchBusinessProvider.getVendorBusiness();
      return VendorBusinessesModel.fromJson(result);
    } catch (e) {
      logger.e("=============getVendorBusiness=====================");
      logger.e(e.toString());
      throw e;
    }
  }

  Future<Map<String,dynamic>> switchUser() async {
    try {
      final result = await switchBusinessProvider.switchUser();
      return result;
    } catch (e) {
      logger.e("=============switchUser=====================");
      logger.e(e.toString());
      throw e;
    }
  }
}
