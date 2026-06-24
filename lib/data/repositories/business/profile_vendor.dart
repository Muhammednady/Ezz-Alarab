import 'dart:io';
import 'package:ezzalarab/data/models/business/vendor_profile.dart';
import 'package:ezzalarab/data/models/home_page/home/categories_list_model.dart';
import 'package:ezzalarab/data/models/home_page/home/states.dart';
import 'package:ezzalarab/data/providers/business/profile_vendor.dart';

class VendorProfileRepository {
  final VendorProfileProvider vendorProfileProvider;

  VendorProfileRepository({required this.vendorProfileProvider});

  Future<VendorProfileModel> getVendorProfile() async {
    try {
      final result = await vendorProfileProvider.getVendorProfile();
      return VendorProfileModel.fromJson(result);
    } catch (e) {
      rethrow;
    }
  }

  Future<VendorProfileModel> updateVendorProfile({
    required Map<String, dynamic> data,
    File? logo,
    File? background,
  }) async {
    try {
      final result = await vendorProfileProvider.updateVendorProfile(
        data: data,
        logo: logo,
        background: background,
      );
      return VendorProfileModel.fromJson(result['vendor']);
    } catch (e) {
      rethrow;
    }
  }

  Future<CategoriesModel> getCategories() async {
    try {
      final result = await vendorProfileProvider.getCategories();
      return CategoriesModel.fromJson(result);
    } catch (e) {
      throw e;
    }
  }

  Future<StatesModel> getStates() async {
    try {
      final result = await vendorProfileProvider.getStates();
      return StatesModel.fromJson(result);
    } catch (e) {
      throw e;
    }
  }
}
