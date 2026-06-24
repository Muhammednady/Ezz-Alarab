import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:ezzalarab/data/models/vendor_business.dart';
import 'package:meta/meta.dart';

import 'package:ezzalarab/core/classes/failure.dart';
import 'package:ezzalarab/data/repositories/switch_business.dart';

part 'switch_business_state.dart';

class SwitchBusinessCubit extends Cubit<SwitchBusinessState> {
  SwitchBusinessRepository switchBusinessRepository;
  SwitchBusinessCubit(this.switchBusinessRepository)
    : super(SwitchBusinessInitial());

  //switch between businesses
  void switchBusiness(int businessId) async {
    try {
      emit(SwitchBusinessLoadingState());

      final result = await switchBusinessRepository.switchBusiness(
        businessId: businessId,
      );

      emit(SwitchBusinessSuccessState(message: result['message']));
    } on ApiException catch (e) {
      emit(SwitchBusinessFailureState(error: e.failure.message));
    }
  }

  //final vendors = List.empty(growable: true);
  void getVendorBusinesses() async {
    try {
      emit(GetVendorBusinessesLoadingState());

      final result = await switchBusinessRepository.getVendorBusiness();

      // ✅ Debug: طباعة الداتا
      log("📦 Vendors Data: ${result.vendors?.data}");
      log("📊 Vendors Count: ${result.vendors?.data?.length}");

      // ✅ تأكد إن الداتا مش null
     // if (result.vendors?.data != null && result.vendors!.data!.isNotEmpty) {
        emit(
          GetVendorBusinessesSuccessState(businessess: result.vendors!.data!),
        );
        log(
          "✅ Success State Emitted with ${result.vendors!.data!.length} businesses",
        );
      // } else {
      //   emit(GetVendorBusinessesFailureState(error: "No businesses found"));
      //   log("⚠️ No businesses found");
      // }
    } on ApiException catch (e) {
      log("❌ Error: ${e.failure.message}");
      emit(GetVendorBusinessesFailureState(error: e.failure.message));
    } catch (e) {
      log("❌ Unexpected Error: $e");
      emit(GetVendorBusinessesFailureState(error: e.toString()));
    }
  }

  void switchUser() async {
    try {
      final result = await switchBusinessRepository.switchUser();
      log(result.toString());
    } on ApiException catch (e) {
      log(e.failure.message);
    }
  }
}
