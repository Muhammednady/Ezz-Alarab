// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:bloc/bloc.dart';

import 'package:ezzalarab/core/classes/dio_helper.dart';
import 'package:ezzalarab/core/classes/failure.dart';
import 'package:ezzalarab/data/models/langauge.dart';
import 'package:ezzalarab/data/repositories/langugae.dart';

import '../../../core/classes/cache_helper.dart';

part 'language_state.dart';

class LanguageCubit extends Cubit<LanguageState> {
  LangugeRepository langugeRepository;
  LanguageCubit(this.langugeRepository)
    : super(LanguageState(languageCode: CacheHelper.getLang()));

  final appLangs = ["english", 'arabic'];
  final appLangscodes = ["en", 'ar'];
  void changeLanguage(String languageCode) async {
    await CacheHelper.storeLang(languageCode);
    DioHelper.updateLangCode();
    emit(LanguageChanged(languageCode: languageCode));
  }

  Future<void> changeUserLanguageAPI(String langCode) async {
    try {
      emit(ChangeLanguageLoadingState(languageCode: state.languageCode));
      final result = await langugeRepository.changeLangugae(langCode: langCode);
      await CacheHelper.storeLang(result.user!.language!);
      DioHelper.updateLangCode();
      emit(
        ChangeLanguageSuccessState(
          languageModel: result,
          languageCode: result.user!.language!,
        ),
      );
    } on ApiException catch (e) {
      emit(
        ChangeLanguageFailureState(
          error: e.failure.message,
          languageCode: state.languageCode,
        ),
      );
    }
  }
}
