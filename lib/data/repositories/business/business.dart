import 'package:ezzalarab/data/models/auth/switch_to_user.dart';
import 'package:ezzalarab/data/models/business/business_account.dart';
import 'package:ezzalarab/data/models/business/switch_business.dart';
import 'package:ezzalarab/data/providers/business/business.dart';

class BusinessRepository {
  final BusinessProvider businessProvider;

  BusinessRepository({required this.businessProvider});

  Future<BusinessAccountModel> getBusinessAccounts({int page = 1}) async {
    try {
      final result = await businessProvider.getBusinessAccounts(page: page);
      return BusinessAccountModel.fromJson(result);
    } catch (e) {
      rethrow;
    }
  }

  Future<SwitchBusinessModel> switchBusiness({required int businessId}) async {
    try {
      final result = await businessProvider.switchBusiness(
        businessId: businessId,
      );
      return SwitchBusinessModel.fromJson(result);
    } catch (e) {
      rethrow;
    }
  }

  Future<SwitchToUserModel> switchToUser() async {
    try {
      final result = await businessProvider.switchToUser();
      return SwitchToUserModel.fromJson(result);
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>> logout() async {
    try {
      final result = await businessProvider.logout();
      return result;
    } catch (e) {
      rethrow;
    }
  }
}
