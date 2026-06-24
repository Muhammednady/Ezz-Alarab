part of 'switch_business_cubit.dart';

@immutable
abstract class SwitchBusinessState {}

class SwitchBusinessInitial extends SwitchBusinessState {}

// Loading State
class GetVendorBusinessesLoadingState extends SwitchBusinessState {}

// Success State
class GetVendorBusinessesSuccessState extends SwitchBusinessState {
  final List<VendorBusiness> businessess;

  GetVendorBusinessesSuccessState({required this.businessess});
}

// Failure State
class GetVendorBusinessesFailureState extends SwitchBusinessState {
  final String error;

  GetVendorBusinessesFailureState({required this.error});
}

// Switch Business States
class SwitchBusinessLoadingState extends SwitchBusinessState {}

class SwitchBusinessSuccessState extends SwitchBusinessState {
  final String message;

  SwitchBusinessSuccessState({required this.message});
}

class SwitchBusinessFailureState extends SwitchBusinessState {
  final String error;

  SwitchBusinessFailureState({required this.error});
}
