// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:ezzalarab/core/classes/failure.dart';
import 'package:ezzalarab/data/repositories/auth/reeset_password.dart';
part 'reset_password_state.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  ResetPasswordRepository resetPasswordRepository;
  ResetPasswordCubit(this.resetPasswordRepository)
    : super(ResetPasswordState(
      isNewPasswordShown: false,
      isConfirmNewPasswordShown: false
    ));

  void resetPassword({
    required String newPassword,
    required String newConfirmPassword,
  }) async {
    try {
      emit(ResetPasswordLoadingState( isNewPasswordShown: false,
      isConfirmNewPasswordShown: false));
      final data = {
        "new_password": newPassword,
        "new_password_confirmation": newConfirmPassword,
      };
      final result = await resetPasswordRepository.resetPassword(data);
      emit(ResetPasswordSuccessState(message: result["message"], isNewPasswordShown: false,
      isConfirmNewPasswordShown: false));
    } on ApiException catch (e) {
      log(e.toString());
      emit(ResetPasswordFailureState(error: e.failure.message, isNewPasswordShown: false,
      isConfirmNewPasswordShown: false));
    }

  }

   
  void toggleNewPasswordState() {
    emit(
      ResetPasswordState(
        isNewPasswordShown: !state.isNewPasswordShown,
        isConfirmNewPasswordShown: state.isConfirmNewPasswordShown,
      ),
    );
  }

  void toggleConfirmNewPasswordState() {
    emit(
      ResetPasswordState(
        isNewPasswordShown: state.isNewPasswordShown,
        isConfirmNewPasswordShown: !state.isConfirmNewPasswordShown
      ),
    );
  }

  }

