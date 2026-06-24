import '../../providers/auth/reset_password.dart';

class ResetPasswordRepository {
  ResetPasswordRepository({required this.resetPasswordProvider});
  ResetPasswordProvider resetPasswordProvider;

  Future<Map<String,dynamic>> resetPassword(Map data) async {
    try {
      final result = await resetPasswordProvider.resetPassword(data:data);
      return result;
    } catch (e) {
      throw e;
    }
  }
}