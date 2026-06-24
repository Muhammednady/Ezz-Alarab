import '../../providers/auth/verify_otp.dart';

class VerifyOtpRepository {
  VerifyOtpRepository({required this.verifyOtpProvider});
  VerifyOtpProvider verifyOtpProvider;

  Future<Map<String, dynamic>> postVerifyOtp({required Map<String,dynamic> data}) async {
    try {
      final result = await verifyOtpProvider.verifyOtp(data:data);
      return result;
    } catch (e) {
      throw e;
    }
  }

}