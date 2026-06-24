import 'package:ezzalarab/data/models/business/vendor_profile.dart';
import 'package:ezzalarab/data/models/home_page/home/categories_list_model.dart';
import 'package:ezzalarab/data/models/home_page/home/states.dart';

abstract class VendorProfileState {}

class VendorProfileInitial extends VendorProfileState {}

class VendorProfileLoading extends VendorProfileState {}

class VendorProfileLoaded extends VendorProfileState {
  final VendorProfileModel profile;

  VendorProfileLoaded(this.profile);
}

class VendorProfileUpdating extends VendorProfileState {}

class VendorProfileUpdated extends VendorProfileState {
  final VendorProfileModel profile;

  VendorProfileUpdated(this.profile);
}

class VendorProfileError extends VendorProfileState {
  final String message;

  VendorProfileError(this.message);
}

class CategoriesLoading extends VendorProfileState {}

class CategoriesLoaded extends VendorProfileState {
  final List<Categorry> categories;

  CategoriesLoaded(this.categories);
}

class CategoriesError extends VendorProfileState {
  final String message;

  CategoriesError(this.message);
}

class StatesLoading extends VendorProfileState {}

class StatesLoaded extends VendorProfileState {
  final List<States> states;

  StatesLoaded(this.states);
}

class StatesError extends VendorProfileState {
  final String message;

  StatesError(this.message);
}
