import 'package:bloc/bloc.dart';
import '../../../core/classes/failure.dart';
import '../../../data/repositories/auth/password_manager.dart';

part 'settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  final PasswordManagerRepository passwordManagerRepository;
  SettingsCubit({required this.passwordManagerRepository})
    : super(
        SettingsState(
          isCurrentPasswordShown: false,
          isNewPasswordShown: false,
          isConfirmPasswordShown: false,
        ),
      );

  void changePassword(Map data) async {
    try {
      emit(
        ChangePasswordLoadingState(
          isCurrentPasswordShown: state.isCurrentPasswordShown,
          isNewPasswordShown: state.isNewPasswordShown,
          isConfirmPasswordShown: state.isConfirmPasswordShown,
        ),
      );

      final result = await passwordManagerRepository.changePassword(data);
      emit(
        ChangePasswordSuccessState(
          response: result,
          isCurrentPasswordShown: state.isCurrentPasswordShown,
          isNewPasswordShown: state.isNewPasswordShown,
          isConfirmPasswordShown: state.isConfirmPasswordShown,
        ),
      );
    } on ApiException catch (e) {
      emit(
        ChangePasswordFailureState(
          error: e.failure.message,
          isCurrentPasswordShown: state.isCurrentPasswordShown,
          isNewPasswordShown: state.isNewPasswordShown,
          isConfirmPasswordShown: state.isConfirmPasswordShown,
        ),
      );
    }
  }

  void deleteAccount(String password) async{
    try {
      emit(
        DeleteAccountLoadingState(
          isCurrentPasswordShown: false,
          isConfirmPasswordShown: false,
          isNewPasswordShown: false,
        ),
      );
      await passwordManagerRepository.deleteAccount(password);
      emit(
        DeleteAccountSuccessState(
          isCurrentPasswordShown: false,
          isConfirmPasswordShown: false,
          isNewPasswordShown: false,
        ),
      );
    } on ApiException catch (e) {
      emit(
        DeleteAccountErrorState(
          isCurrentPasswordShown: false,
          isConfirmPasswordShown: false,
          isNewPasswordShown: false,
          message: e.failure.message,
        ),
      );
    }
  }

  void manageNotifications() {}

  void toggleCurrentPasswordState() {
    emit(
      SettingsState(
        isCurrentPasswordShown: !state.isCurrentPasswordShown,
        isNewPasswordShown: state.isNewPasswordShown,
        isConfirmPasswordShown: state.isConfirmPasswordShown,
      ),
    );
  }

  void toggleNewPasswordState() {
    emit(
      SettingsState(
        isCurrentPasswordShown: state.isCurrentPasswordShown,
        isNewPasswordShown: !state.isNewPasswordShown,
        isConfirmPasswordShown: state.isConfirmPasswordShown,
      ),
    );
  }

  void toggleConfirmPasswordState() {
    emit(
      SettingsState(
        isCurrentPasswordShown: state.isCurrentPasswordShown,
        isNewPasswordShown: state.isNewPasswordShown,
        isConfirmPasswordShown: !state.isConfirmPasswordShown,
      ),
    );
  }
}
