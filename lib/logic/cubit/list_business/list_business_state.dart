part of 'list_business_cubit.dart';

class ListBusinessState {
  final List<Items> categories;
  final List<States> areas;
  final List<String> languages;
  final List<String> languagesSelected;
  final List<String> categoriesSelected;
  final String? area;
  final bool isCategoriesLoading;
  final bool isAreasLoading;
  final bool isLanguagesLoading;
  final File? businessImage;
  final File? businessBackground;
  final bool switchValue;

  ListBusinessState({
    required this.isCategoriesLoading,
    required this.isAreasLoading,
    required this.isLanguagesLoading,
    required this.categories,
    required this.languagesSelected,
    required this.languages,
    required this.areas,
    required this.categoriesSelected,
    required this.area,
    required this.switchValue,
    this.businessImage,
    this.businessBackground,
  });

  copyWith({
    bool? isCategoriesLoading,
    bool? isAreasLoading,
    bool? isLanguagesLoading,
    List<Items>? categories,
    List<States>? areas,
    List<String>? languages,
    List<String>? languagesSelected,
    List<String>? categoriesSelected,
    String? area,
    bool? switchValue,
    File? imageBusiness,
    File? backgroundBusiness,
  }) {
    return ListBusinessState(
      isCategoriesLoading: isCategoriesLoading ?? this.isCategoriesLoading,
      isAreasLoading: isAreasLoading ?? this.isAreasLoading,
      categories: categories ?? this.categories,
      areas: areas ?? this.areas,
      categoriesSelected: categoriesSelected ?? this.categoriesSelected,
      area: area ?? this.area,
      switchValue: switchValue ?? this.switchValue,
      isLanguagesLoading: isCategoriesLoading ?? this.isLanguagesLoading,
      languagesSelected: languagesSelected ?? this.languagesSelected,
      languages: languages ?? this.languages,
      businessImage: imageBusiness ?? this.businessImage,
      businessBackground: backgroundBusiness ?? this.businessBackground,
    );
  }
}

class SendBusinessLoadingState extends ListBusinessState {
  SendBusinessLoadingState({
    required super.isCategoriesLoading,
    required super.isAreasLoading,
    required super.categories,
    required super.areas,
    required super.categoriesSelected,
    required super.area,
    required super.switchValue,
    required super.isLanguagesLoading,
    required super.languagesSelected,
    required super.languages,
    required super.businessImage,
    required super.businessBackground,
  });
}

class SendBusinessSuccessState extends ListBusinessState {
  final String messge;
  final bool finalStep;
  final int? vendorId;
  SendBusinessSuccessState({
    this.vendorId,
    required this.finalStep,
    required this.messge,
    required super.isCategoriesLoading,
    required super.isAreasLoading,
    required super.categories,
    required super.areas,
    required super.categoriesSelected,
    required super.area,
    required super.switchValue,
    required super.isLanguagesLoading,
    required super.languagesSelected,
    required super.languages,
    required super.businessImage,
    required super.businessBackground,
  });
}

class SendBusinessFailureState extends ListBusinessState {
  final String error;
  SendBusinessFailureState({
    required this.error,
    required super.isCategoriesLoading,
    required super.isAreasLoading,
    required super.categories,
    required super.areas,
    required super.categoriesSelected,
    required super.area,
    required super.switchValue,
    required super.isLanguagesLoading,
    required super.languagesSelected,
    required super.languages,
    required super.businessImage,
    required super.businessBackground,
  });
}
