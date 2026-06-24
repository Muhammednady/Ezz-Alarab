part of 'verify_otp_cubit.dart';

sealed class VerifyOtpState  {
  const VerifyOtpState();

  @override
  List<Object?> get props => [];
}

class VerifyOtpInitial extends VerifyOtpState {}

class VerifyOtpLoading extends VerifyOtpState {}

class VerifyOtpSuccess extends VerifyOtpState {
  final String message;
  const VerifyOtpSuccess({required this.message});

  @override
  List<Object?> get props => [message];
}

class VerifyOtpFailure extends VerifyOtpState {
  final String errorMessage;
  const VerifyOtpFailure({required this.errorMessage});

  @override
  List<Object?> get props => [errorMessage];
}

class VerifyOtpTimerUpdate extends VerifyOtpState {
  final int secondsRemaining;
  final bool isResendEnabled;
  const VerifyOtpTimerUpdate(this.secondsRemaining,
      {required this.isResendEnabled});

  @override
  List<Object?> get props => [secondsRemaining, isResendEnabled];
}

class VerifyOtpResendRequested extends VerifyOtpState {}
