// logic/cubit/business/business_profile/business_profile_cubit.dart
import 'dart:developer';
import 'package:bloc/bloc.dart';
import 'package:ezzalarab/core/classes/cache_helper.dart';
import 'package:ezzalarab/core/classes/failure.dart';
import 'package:ezzalarab/data/models/auth/switch_to_user.dart';
import 'package:ezzalarab/data/models/business/business_account.dart';
import 'package:ezzalarab/data/models/business/switch_business.dart';
import 'package:ezzalarab/data/repositories/business/business.dart';
import 'package:ezzalarab/logic/cubit/business_profile/business_change_notifier.dart';

part 'business_profile_state.dart';

class BusinessProfileCubit extends Cubit<BusinessProfileState> {
  final BusinessRepository businessRepository;

  BusinessProfileCubit({required this.businessRepository})
    : super(BusinessProfileInitial());

  BusinessItem? _selectedBusiness;

  Future<void> getBusinessAccounts({int page = 1}) async {
    try {
      emit(GetBusinessAccountsLoading());

      final result = await businessRepository.getBusinessAccounts(page: page);
      final savedBusinessId = CacheHelper.getCurrentBusinessId();

      if (result.vendors?.items?.isNotEmpty == true) {
        if (savedBusinessId != null) {
          _selectedBusiness = result.vendors!.items!.firstWhere(
            (b) => b.id == savedBusinessId,
            orElse: () => result.vendors!.items!.first,
          );
        } else {
          _selectedBusiness = result.vendors!.items!.first;
          await _autoSwitchToFirstBusiness(_selectedBusiness!);
        }
      }

      emit(
        GetBusinessAccountsSuccess(
          businessAccountModel: result,
          selectedBusiness: _selectedBusiness,
        ),
      );
    } on ApiException catch (e) {
      log("❌ ApiException: ${e.failure.message}");
      emit(GetBusinessAccountsFailure(message: e.failure.message));
    } catch (e) {
      log("❌ Unknown error: $e");
      emit(
        GetBusinessAccountsFailure(message: 'Failed to load business accounts'),
      );
    }
  }

  Future<void> _autoSwitchToFirstBusiness(BusinessItem business) async {
    try {
      log("🔄 Auto switching to first business: ${business.businessName}");

      await businessRepository.switchBusiness(businessId: business.id!);

      await CacheHelper.storeCurrentBusinessId(business.id!);
      await CacheHelper.storeCurrentBusinessName(business.businessName ?? '');

      BusinessChangeNotifier().notifyBusinessChanged(business.id!);

      log("✅ Auto switch completed successfully");
    } catch (e) {
      log("⚠️ Auto switch failed: $e");
      await CacheHelper.storeCurrentBusinessId(business.id!);
      await CacheHelper.storeCurrentBusinessName(business.businessName ?? '');
    }
  }

  Future<void> switchBusiness(BusinessItem business) async {
    try {
      if (state is! GetBusinessAccountsSuccess) return;

      final currentState = state as GetBusinessAccountsSuccess;

      emit(SwitchBusinessLoading(switchingTo: business));

      log(
        "📤 Switching to business: ${business.businessName} (ID: ${business.id})",
      );

      final result = await businessRepository.switchBusiness(
        businessId: business.id!,
      );

      _selectedBusiness = business;

      await CacheHelper.storeCurrentBusinessId(business.id!);
      await CacheHelper.storeCurrentBusinessName(business.businessName ?? '');

      log("✅ Business switched successfully");

      emit(
        GetBusinessAccountsSuccess(
          businessAccountModel: currentState.businessAccountModel,
          selectedBusiness: _selectedBusiness,
        ),
      );

      emit(
        SwitchBusinessSuccess(
          switchBusinessModel: result,
          selectedBusiness: business,
        ),
      );

      emit(
        GetBusinessAccountsSuccess(
          businessAccountModel: currentState.businessAccountModel,
          selectedBusiness: _selectedBusiness,
        ),
      );
    } on ApiException catch (e) {
      log("❌ ApiException: ${e.failure.message}");
      emit(SwitchBusinessFailure(message: e.failure.message));

      if (state is! GetBusinessAccountsSuccess) {
        getBusinessAccounts();
      }
    } catch (e) {
      log("❌ Unknown error: $e");
      emit(SwitchBusinessFailure(message: 'Failed to switch business'));

      if (state is! GetBusinessAccountsSuccess) {
        getBusinessAccounts();
      }
    }
  }

  Future<void> switchToUser() async {
    try {
      emit(SwitchToUserLoading());

      log("📤 Switching to user mode");

      final result = await businessRepository.switchToUser();

      log("✅ Switched to user mode successfully");
      log("📋 User Data: ${result.data?.userData?.name}");

      if (result.data?.userData == null) {
        throw Exception('No user data returned from server');
      }

      final userData = result.data!.userData!;

      CacheHelper.storeName(userData.name ?? '');
      CacheHelper.storeEmail(userData.email ?? '');
      CacheHelper.storeAvatr(userData.avatar ?? '');
      CacheHelper.storeRole(userData.isVendor ?? false);

      log("✅ User data saved successfully");
      log("📋 Name: ${userData.name}");
      log("📋 Email: ${userData.email}");
      log("📋 Is Vendor: ${userData.isVendor}");

      emit(SwitchToUserSuccess(userData: result));
    } on ApiException catch (e) {
      log("❌ ApiException: ${e.failure.message}");
      emit(SwitchToUserFailure(message: e.failure.message));
    } catch (e) {
      log("❌ Unknown error in cubit: $e");
      emit(SwitchToUserFailure(message: 'Failed to switch to user mode: $e'));
    }
  }

  Future<void> logout() async {
    try {
      emit(BusinessProfileLoadingLoggedOut());

      log("📤 Logging out...");

      await businessRepository.logout();

      // Clear all cached data
      await CacheHelper.removeAll();

      log("✅ Logged out successfully");

      emit(BusinessProfileSuccessLoggedOut());
    } on ApiException catch (e) {
      log("❌ ApiException: ${e.failure.message}");
      emit(BusinessProfileFailureLoggedOut(message: e.failure.message));
    } catch (e) {
      log("❌ Unknown error: $e");
      emit(BusinessProfileFailureLoggedOut(message: 'Failed to logout'));
    }
  }

  BusinessItem? get selectedBusiness => _selectedBusiness;
}
