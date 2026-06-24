

import '../../models/auth/log_in.dart';
import '../../models/auth/social_login.dart';
import '../../providers/auth/login.dart';

class LogInRepository {
  LogInRepository({required this.loginProvider});
  LoginProvider loginProvider;

  Future<LoginModel> postLogIn({required Map<String,dynamic> data}) async {
    try {
      final result = await loginProvider.logIn(data:data);
      return LoginModel.fromJson(result);
    } catch (e) {
      throw e;
    }
  }

    Future<SocialLoginModel> socialpostLogIn({required Map<String,dynamic> data}) async {
    try {
      final result = await loginProvider.sociallogIn(data:data);
      return SocialLoginModel.fromJson(result);
    } catch (e) {
      throw e;
    }
  }
}