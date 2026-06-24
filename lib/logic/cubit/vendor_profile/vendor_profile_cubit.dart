import 'dart:io';
import 'package:ezzalarab/core/classes/failure.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ezzalarab/data/repositories/business/profile_vendor.dart';
import 'package:ezzalarab/logic/cubit/vendor_profile/vendor_profile_state.dart';

class VendorProfileCubit extends Cubit<VendorProfileState> {
  final VendorProfileRepository _repository;

  VendorProfileCubit(this._repository) : super(VendorProfileInitial());

  // =================== Get Vendor Profile ===================
  Future<void> getVendorProfile() async {
    emit(VendorProfileLoading());
    try {
      final profile = await _repository.getVendorProfile();
      emit(VendorProfileLoaded(profile));
    } on ApiException catch (e) {
      emit(VendorProfileError(e.failure.message));
    } catch (e) {
      emit(VendorProfileError(e.toString()));
    }
  }

  // =================== Update Vendor Profile ===================
  Future<void> updateVendorProfile({
    required Map<String, dynamic> data,
    File? logo,
    File? background,
  }) async {
    emit(VendorProfileUpdating());
    try {
      final updatedProfile = await _repository.updateVendorProfile(
        data: data,
        logo: logo,
        background: background,
      );
      emit(VendorProfileUpdated(updatedProfile));
    } on ApiException catch (e) {
      emit(VendorProfileError(e.failure.message));
    } catch (e) {
      emit(VendorProfileError(e.toString()));
    }
  }

  void getCategories() async {
    try {
      emit(CategoriesLoading());
      final result = await _repository.getCategories();
      emit(CategoriesLoaded(result.categories));
    } on ApiException catch (e) {
      emit(CategoriesError(e.failure.message));
    }
  }

  // =================== Refresh ===================
  void refreshProfile() {
    getVendorProfile();
  }

  void getStates() async {
    try {
      emit(StatesLoading());
      final result = await _repository.getStates();
      emit(StatesLoaded(result.states));
    } on ApiException catch (e) {
      emit(StatesError(e.failure.message));
    }
  }
}
