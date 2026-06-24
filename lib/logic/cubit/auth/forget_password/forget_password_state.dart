part of 'forget_password_cubit.dart';

@immutable
sealed class ForgetPasswordState {}

final class ForgetPasswordInitial extends ForgetPasswordState {}



final class ForgetPasswordLoadingState extends ForgetPasswordState {}
final class ForgetPasswordSucessState extends ForgetPasswordState {
  final String messsage;

  ForgetPasswordSucessState({required this.messsage});
  
}
final class ForgetPasswordFailureState extends ForgetPasswordState {
  final String error;

  ForgetPasswordFailureState({required this.error});
  
}

