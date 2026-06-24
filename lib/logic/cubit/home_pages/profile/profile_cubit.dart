// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:bloc/bloc.dart';
import 'package:ezzalarab/core/classes/cache_helper.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:meta/meta.dart';
import 'package:ezzalarab/data/repositories/home_page/profile.dart';
part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileRepository profileRepository;
  ProfileCubit(this.profileRepository) : super(ProfileInitial());

  void logout() async {
    emit(ProfileLoadingLoggedOut());
    try {
      await GoogleSignIn.instance.signOut();
      await FacebookAuth.instance.logOut();
      // await AppleAU
      await CacheHelper.getAuthToken();
      await profileRepository.logout();
      await CacheHelper.removeAll();
      emit(ProfileSuccessLoggedOut());
    } catch (e) {
      emit(ProfileFailureLoggedOut());
    }
  }
}
