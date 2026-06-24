part of 'reset_password_cubit.dart';

class ResetPasswordState {
  final bool isNewPasswordShown;
  final bool isConfirmNewPasswordShown;

  ResetPasswordState({
    required this.isNewPasswordShown,
    required this.isConfirmNewPasswordShown,
  });
}
final class ResetPasswordLoadingState extends ResetPasswordState {
  ResetPasswordLoadingState({required super.isNewPasswordShown, required super.isConfirmNewPasswordShown});
  
}


final class ResetPasswordSuccessState extends ResetPasswordState {
  final String message;

  ResetPasswordSuccessState({required this.message, required super.isNewPasswordShown, required super.isConfirmNewPasswordShown});
  
}


final class ResetPasswordFailureState extends ResetPasswordState {
  final String error;

  ResetPasswordFailureState({required this.error, required super.isNewPasswordShown, required super.isConfirmNewPasswordShown});
  
}




