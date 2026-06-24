part of 'edit_profile_cubit.dart';

class EditProfileState {
  final bool isPasswordShown;
  final bool isPasswordRequired;
  final File? selectedAvatar;

  EditProfileState({
    required this.isPasswordShown,
    required this.isPasswordRequired,
    this.selectedAvatar,
  });
}

class GetProfileLoadingState extends EditProfileState {
  GetProfileLoadingState({
    required super.isPasswordShown,
    required super.isPasswordRequired,
    super.selectedAvatar,
  });
}

class GetProfileSuccessState extends EditProfileState {
  final User userInfo;
  GetProfileSuccessState({
    required super.isPasswordShown,
    required super.isPasswordRequired,
    required this.userInfo,
    super.selectedAvatar,
  });
}

class GetProfileFailureState extends EditProfileState {
  final String message;
  GetProfileFailureState({
    required super.isPasswordShown,
    required super.isPasswordRequired,
    required this.message,
    super.selectedAvatar,
  });
}

class EditProfileLoadingState extends EditProfileState {
  EditProfileLoadingState({
    required super.isPasswordShown,
    required super.isPasswordRequired,
    super.selectedAvatar,
  });
}

class EditProfileSuccessState extends EditProfileState {
  EditProfileSuccessState({
    required super.isPasswordShown,
    required super.isPasswordRequired,
    super.selectedAvatar,
  });
}

class EditProfileFailureState extends EditProfileState {
  final String message;
  EditProfileFailureState({
    required super.isPasswordShown,
    required super.isPasswordRequired,
    required this.message,
    super.selectedAvatar,
  });
}

class GetCurrentLocationDetailsLoadingState extends EditProfileState {
  GetCurrentLocationDetailsLoadingState({
    required super.isPasswordShown,
    required super.isPasswordRequired,
    super.selectedAvatar,
  });
}

class GetCurrentLocationDetailsSuccessState extends EditProfileState {
  final String position;
  GetCurrentLocationDetailsSuccessState({
    required super.isPasswordShown,
    required super.isPasswordRequired,
    required this.position,
    super.selectedAvatar,
  });
}

class GetCurrentLocationDetailsFailureState extends EditProfileState {
  final String message;
  GetCurrentLocationDetailsFailureState({
    required super.isPasswordShown,
    required super.isPasswordRequired,
    required this.message,
    super.selectedAvatar,
  });
}

class AvatarSelectedState extends EditProfileState {
  AvatarSelectedState({
    required super.isPasswordShown,
    required super.isPasswordRequired,
    required super.selectedAvatar,
  });
}

class UpdateAvatarLoadingState extends EditProfileState {
  UpdateAvatarLoadingState({
    required super.isPasswordShown,
    required super.isPasswordRequired,
    super.selectedAvatar,
  });
}

class UpdateAvatarSuccessState extends EditProfileState {
  UpdateAvatarSuccessState({
    required super.isPasswordShown,
    required super.isPasswordRequired,
    super.selectedAvatar,
  });
}

class UpdateAvatarFailureState extends EditProfileState {
  final String message;
  UpdateAvatarFailureState(
    this.message, {
    required super.isPasswordShown,
    required super.isPasswordRequired,
    super.selectedAvatar,
  });
}
