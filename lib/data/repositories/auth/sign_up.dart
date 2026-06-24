import '../../models/auth/sign_up.dart';
import '../../providers/auth/sign_up.dart';

class SignUpRepository {
  SignUpRepository({required this.signUpProvider});
  SignUpProvider signUpProvider;

  Future<RegisterModel> signUp(Map data) async {
    try {
      final result = await signUpProvider.signUp(data:data);
      return RegisterModel.fromJson(result);
    } catch (e) {
      throw e;
    }
  }
}