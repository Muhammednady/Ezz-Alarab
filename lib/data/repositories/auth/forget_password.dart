import '../../providers/auth/forget_password.dart';

class ForgetPasswordRepository {
  ForgetPasswordRepository({required this.forgetPasswordProvider});
  ForgetPasswordProvider forgetPasswordProvider;

  Future<Map<String,dynamic>> forgetPassword({required Map<String,dynamic> data}) async {
    try {
      final result = await forgetPasswordProvider.forgetPassword(data:data);
      return result;
    } catch (e) {
      throw e;
    }
  }

}