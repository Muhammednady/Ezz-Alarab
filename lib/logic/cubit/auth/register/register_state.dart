part of 'register_cubit.dart';

class RegisterState {
  final bool isPasswordShown;
  final bool isConfirmPasswordShown;
  final bool isChecked;

  RegisterState({
    required this.isChecked,
    required this.isPasswordShown,
    required this.isConfirmPasswordShown,
  });
}

class RegisterLoadingState extends RegisterState {
  RegisterLoadingState({
    required super.isChecked,
    required super.isPasswordShown,
    required super.isConfirmPasswordShown,
  });
}

class RegisterSuccessState extends RegisterState {
  RegisterSuccessState({
    required super.isChecked,
    required super.isPasswordShown,
    required super.isConfirmPasswordShown,
  });
}

class RegisterFailureState extends RegisterState {
  final String message;

  RegisterFailureState({
    required this.message,
    required super.isChecked,
    required super.isPasswordShown,
    required super.isConfirmPasswordShown,
  });
}
