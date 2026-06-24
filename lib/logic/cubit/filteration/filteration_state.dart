import '../../../data/models/service_item.dart';
import '../../../data/models/services.dart';

sealed class ServicesFilterState {}

final class GetServicesFilterLoadingState extends ServicesFilterState {}

final class GetServicesFiltersuccesState extends ServicesFilterState {
  final List<Item> services;

  GetServicesFiltersuccesState({required this.services});
}

final class GetServicesFilterFAilureState extends ServicesFilterState {
  final String message;

  GetServicesFilterFAilureState({required this.message});
}

class GetServiceFilterItemLoadingState extends ServicesFilterState {}

class GetServiceFilterItemSuccessState extends ServicesFilterState {
  final Vendor vendor;

  GetServiceFilterItemSuccessState({required this.vendor});
}

class GetServiceFilterItemErrorState extends ServicesFilterState {}

