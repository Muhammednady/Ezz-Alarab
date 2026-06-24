part of 'settings_cubit.dart';

class SettingsState {
  final bool isCurrentPasswordShown;
  final bool isNewPasswordShown;
  final bool isConfirmPasswordShown;

  SettingsState({
    required this.isCurrentPasswordShown,
    required this.isNewPasswordShown,
    required this.isConfirmPasswordShown,
  });
}

class ChangePasswordLoadingState extends SettingsState {
  ChangePasswordLoadingState({
    required super.isCurrentPasswordShown,
    required super.isNewPasswordShown,
    required super.isConfirmPasswordShown,
  });
}

class ChangePasswordSuccessState extends SettingsState {
  final String response;

  ChangePasswordSuccessState({
    required this.response,
    required super.isCurrentPasswordShown,
    required super.isNewPasswordShown,
    required super.isConfirmPasswordShown,
  });
}

class ChangePasswordFailureState extends SettingsState {
  final String error;

  ChangePasswordFailureState({
    required this.error,
    required super.isCurrentPasswordShown,
    required super.isNewPasswordShown,
    required super.isConfirmPasswordShown,
  });
}

class DeleteAccountLoadingState extends SettingsState {
  DeleteAccountLoadingState({
    required super.isCurrentPasswordShown,
    required super.isNewPasswordShown,
    required super.isConfirmPasswordShown,
  });
}

class DeleteAccountSuccessState extends SettingsState {
  DeleteAccountSuccessState({
    required super.isCurrentPasswordShown,
    required super.isNewPasswordShown,
    required super.isConfirmPasswordShown,
  });
}

class DeleteAccountErrorState extends SettingsState {
  final String message;

  DeleteAccountErrorState({
    required this.message,
    required super.isCurrentPasswordShown,
    required super.isNewPasswordShown,
    required super.isConfirmPasswordShown,
  });
}
