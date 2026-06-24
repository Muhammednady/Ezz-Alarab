part of 'login_cubit.dart';

class LoginState {
  final bool isPasswordShown;

  LoginState({required this.isPasswordShown});
}

class LoginLoadingState extends LoginState {
  LoginLoadingState({required super.isPasswordShown});
}

class LoginSuccessState extends LoginState {
  final bool isVerified;
  LoginSuccessState({required super.isPasswordShown, required this.isVerified});
}

class LoginFailureState extends LoginState {
  final String message;
  LoginFailureState({required this.message, required super.isPasswordShown});
}
