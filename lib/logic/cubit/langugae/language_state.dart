part of 'language_cubit.dart';


 class LanguageState {
  final String languageCode;

  LanguageState({required this.languageCode});
 }


final class LanguageChanged extends LanguageState {
  LanguageChanged({required super.languageCode});

}



final class ChangeLanguageLoadingState extends LanguageState{
  ChangeLanguageLoadingState({required super.languageCode});
}

final class ChangeLanguageSuccessState extends LanguageState{
  final LanguageModel languageModel;

  ChangeLanguageSuccessState({required this.languageModel, required super.languageCode});
}

final class ChangeLanguageFailureState extends LanguageState{
  final String error;

  ChangeLanguageFailureState({required this.error, required super.languageCode});
}