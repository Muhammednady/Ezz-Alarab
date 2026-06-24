// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:bloc/bloc.dart';
import 'package:ezzalarab/core/classes/failure.dart';
import 'package:meta/meta.dart';

import 'package:ezzalarab/data/repositories/auth/forget_password.dart';

part 'forget_password_state.dart';

class ForgetPasswordCubit extends Cubit<ForgetPasswordState> {
  ForgetPasswordRepository forgetPasswordRepository;
  ForgetPasswordCubit(this.forgetPasswordRepository)
    : super(ForgetPasswordInitial());

  Future<void> sendOtp({required String email}) async {
    try {
      emit(ForgetPasswordLoadingState());
      final result = await forgetPasswordRepository.forgetPassword(
        data: {"email": email},
      );
      emit(ForgetPasswordSucessState(messsage: result["message"]));
    } on ApiException catch (e) {
      emit(ForgetPasswordFailureState(error: e.failure.message));
    }
  }
}
