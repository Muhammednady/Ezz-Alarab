import '../../providers/auth/password_manager.dart';

class PasswordManagerRepository {
  PasswordManagerRepository({required this.passwordManagerProvider});
  PasswordManagerProvider passwordManagerProvider;

  Future<String> changePassword(Map data) async {
    try {
      final result = await passwordManagerProvider.changePassword(data:data);
      return result['message'];
    } catch (e) {
      throw e;
    }
  }

  Future<dynamic> deleteAccount(String password) async{
    try {
      final result = await passwordManagerProvider.deleteAccount(password:password);
      return result;
    } catch (e) {
      throw e;
    }
  }
}