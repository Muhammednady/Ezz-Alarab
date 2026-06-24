// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:async';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:ezzalarab/core/classes/cache_helper.dart';
import 'package:ezzalarab/core/classes/dio_helper.dart';
import 'package:ezzalarab/core/classes/failure.dart';

import 'package:ezzalarab/data/repositories/auth/verify_otp.dart';

part 'verify_otp_state.dart';

class VerifyOtpCubit extends Cubit<VerifyOtpState> {
  VerifyOtpRepository verifyOtpRepository;
  VerifyOtpCubit(this.verifyOtpRepository) : super(VerifyOtpInitial());

  Timer? _timer;
  int secondsRemaining = 60; // Set initial countdown time to 60 seconds

  // Method to start the countdown timer
  void startTimer() {
    secondsRemaining = 60; // Reset the countdown to 60 seconds
    emit(
      VerifyOtpTimerUpdate(secondsRemaining, isResendEnabled: false),
    ); // Emit initial time state with resend disabled
    _timer?.cancel(); // Cancel any existing timer before starting a new one
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsRemaining > 0) {
        secondsRemaining--;
        emit(
          VerifyOtpTimerUpdate(secondsRemaining, isResendEnabled: false),
        ); // Emit updated time state
      } else {
        _timer?.cancel();
        emit(
          const VerifyOtpTimerUpdate(0, isResendEnabled: true),
        ); // Enable resend when timer reaches 0
        log('Resend is now enabled');
      }
    });
  }

  // Method to verify OTP
  Future<void> verifyOtp({required String code, required String email}) async {
    emit(VerifyOtpLoading());
    try {
      final data = {"email": email, "otp": code};
      log("data =========== $data");
      final result = await verifyOtpRepository.postVerifyOtp(data: data);
      await CacheHelper.storeAuthToken(result["token"]);
      DioHelper.updateAuthKey();
      emit(VerifyOtpSuccess(message: result["message"]));
    } on ApiException catch (e) {
      emit(VerifyOtpFailure(errorMessage: e.failure.message.toString()));
    }
  }

  // Method to resend OTP and start the timer
  void resendOtp(String fileNo) {
    emit(VerifyOtpResendRequested());
    startTimer();
    log("Resend OTP requested for fileNo: $fileNo");
  }

  @override
  Future<void> close() {
    _timer?.cancel(); // Cancel timer when cubit is closed
    return super.close();
  }
}
