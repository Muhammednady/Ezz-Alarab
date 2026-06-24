import '../../providers/home_page/profile.dart';

class ProfileRepository {
  ProfileRepository({required this.profileProvider});
  ProfileProvider profileProvider;

  Future<Map> logout() async {
    try {
      final result = await profileProvider.logout();
      return result;
    } catch (e) {
      throw e;
    }
  }
}