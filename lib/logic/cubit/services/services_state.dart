part of 'services_cubit.dart';

@immutable
sealed class ServicesState {}

final class ServicesInitial extends ServicesState {}

final class GetServicesLoadingState extends ServicesState {
  final bool isGettingAll;

  GetServicesLoadingState({required this.isGettingAll});
}

 // ignore: must_be_immutable
 class GetServicessuccesState extends ServicesState {
  final List<Item> services;
   bool isGettingAll;

  GetServicessuccesState( { this.isGettingAll=false, required this.services});
}

final class GetServicesFAilureState extends ServicesState {
  final String message;

  GetServicesFAilureState({required this.message});
}

class GetServiceItemLoadingState extends ServicesState {}

class GetServiceItemSuccessState extends ServicesState {
  final Vendor vendor;

  GetServiceItemSuccessState({required this.vendor});
}

class GetServiceItemErrorState extends ServicesState {
  final String message;

  GetServiceItemErrorState({required this.message});
}


class GetAllServicesLoadingState extends ServicesState{}
class GetAllServicesSuccessState extends ServicesState{}
class ChangeCategoryState extends ServicesState {}
