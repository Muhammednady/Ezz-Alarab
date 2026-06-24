// logic/cubit/business/business_profile/business_profile_state.dart
part of 'business_profile_cubit.dart';

abstract class BusinessProfileState {}

class BusinessProfileInitial extends BusinessProfileState {}

class GetBusinessAccountsLoading extends BusinessProfileState {}

class GetBusinessAccountsSuccess extends BusinessProfileState {
  final BusinessAccountModel businessAccountModel;
  final BusinessItem? selectedBusiness;

  GetBusinessAccountsSuccess({
    required this.businessAccountModel,
    this.selectedBusiness,
  });

  List<BusinessItem> get allBusinesses {
    return businessAccountModel.vendors?.items ?? [];
  }

  List<BusinessItem> get otherBusinesses {
    if (selectedBusiness == null) return allBusinesses;
    return allBusinesses.where((b) => b.id != selectedBusiness!.id).toList();
  }
}

class GetBusinessAccountsFailure extends BusinessProfileState {
  final String message;
  GetBusinessAccountsFailure({required this.message});
}

class SwitchBusinessLoading extends BusinessProfileState {
  final BusinessItem switchingTo;
  SwitchBusinessLoading({required this.switchingTo});
}

class SwitchBusinessSuccess extends BusinessProfileState {
  final SwitchBusinessModel switchBusinessModel;
  final BusinessItem selectedBusiness;

  SwitchBusinessSuccess({
    required this.switchBusinessModel,
    required this.selectedBusiness,
  });
}

class SwitchBusinessFailure extends BusinessProfileState {
  final String message;
  SwitchBusinessFailure({required this.message});
}

class SwitchToUserLoading extends BusinessProfileState {}

class SwitchToUserSuccess extends BusinessProfileState {
  final SwitchToUserModel userData;
  SwitchToUserSuccess({required this.userData});
}

class SwitchToUserFailure extends BusinessProfileState {
  final String message;
  SwitchToUserFailure({required this.message});
}

class BusinessProfileLoadingLoggedOut extends BusinessProfileState {}

class BusinessProfileSuccessLoggedOut extends BusinessProfileState {}

class BusinessProfileFailureLoggedOut extends BusinessProfileState {
  final String message;
  BusinessProfileFailureLoggedOut({required this.message});
}
