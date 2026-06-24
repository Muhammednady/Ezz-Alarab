// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:developer';
import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:collection/collection.dart';
import 'package:dio/dio.dart';
import 'package:ezzalarab/core/classes/failure.dart';
import 'package:ezzalarab/core/functions/pick_file.dart';
import 'package:ezzalarab/data/models/home_page/home/states.dart';

import 'package:ezzalarab/data/repositories/list_own_business.dart';

import '../../../data/models/home_page/home/categories_list_model.dart';

part 'list_business_state.dart';

class ListBusinessCubit extends Cubit<ListBusinessState> {
  ListOwnBusinessRepository listOwnBusinessRepository;
  ListBusinessCubit(this.listOwnBusinessRepository)
    : super(
        ListBusinessState(
          isCategoriesLoading: true,
          isAreasLoading: true,
          categories: [],
          areas: [],
          categoriesSelected: [],
          area: null,
          switchValue: true,
          isLanguagesLoading: true,
          languagesSelected: [],
          languages: [],
        ),
      );

  final categories = List<Items>.empty(growable: true);
  //Filter Lists
  final states = List<States>.empty(growable: true);
  final languages = List<String>.empty(growable: true);

  void getStates() async {
    try {
      // emit(GetStatesLoadingState());
      emit(
        ListBusinessState(
          isCategoriesLoading: state.isCategoriesLoading,
          isLanguagesLoading: state.isLanguagesLoading,
          languages: state.languages,
          languagesSelected: state.languagesSelected,
          isAreasLoading: true,
          categories: state.categories,

          areas: state.areas,
          categoriesSelected: state.categoriesSelected,
          area: state.area,
          switchValue: state.switchValue,
        ),
      );
      final result = await listOwnBusinessRepository.getStates();
      states.addAll(result.states);
      emit(
        ListBusinessState(
          isCategoriesLoading: state.isCategoriesLoading,
          isLanguagesLoading: state.isLanguagesLoading,
          languages: state.languages,
          languagesSelected: state.languagesSelected,
          isAreasLoading: false,
          categories: state.categories,
          areas: result.states,
          categoriesSelected: state.categoriesSelected,
          area: result.states.first.name,
          switchValue: state.switchValue,
        ),
      );

      //emit(GetStatesSuccessState(states: result.states));
    } on ApiException {
      emit(
        ListBusinessState(
          isCategoriesLoading: state.isCategoriesLoading,
          isLanguagesLoading: state.isLanguagesLoading,
          languages: state.languages,
          languagesSelected: state.languagesSelected,
          isAreasLoading: false,
          categories: state.categories,
          areas: [],
          categoriesSelected: state.categoriesSelected,
          area: null,
          switchValue: state.switchValue,
        ),
      );
      //emit(GetStatesFailureState(message: e.failure.message));
    }
  }

  void getCategories() async {
    try {
      emit(
        ListBusinessState(
          isCategoriesLoading: true,
          isAreasLoading: state.isAreasLoading,
          isLanguagesLoading: state.isLanguagesLoading,
          languages: state.languages,
          languagesSelected: state.languagesSelected,
          categories: [],
          areas: state.areas,
          categoriesSelected: state.categoriesSelected,
          area: state.area,
          switchValue: state.switchValue,
        ),
      );
      final result = await listOwnBusinessRepository.getCategories();

      result.categories.forEach((cat) {
        categories.addAll(cat.items!);
      });
      emit(
        ListBusinessState(
          isCategoriesLoading: false,
          isAreasLoading: state.isAreasLoading,
          isLanguagesLoading: state.isLanguagesLoading,
          languages: state.languages,
          languagesSelected: state.languagesSelected,
          categories: categories,
          areas: state.areas,
          categoriesSelected: [],
          area: state.area,
          switchValue: state.switchValue,
        ),
      );

      //emit(GetCategoriesSuccessState(categories: result.categories));
    } on ApiException {
      emit(
        ListBusinessState(
          isCategoriesLoading: false,
          isAreasLoading: state.isAreasLoading,
          isLanguagesLoading: state.isLanguagesLoading,
          languages: state.languages,
          languagesSelected: state.languagesSelected,
          categories: [],
          areas: state.areas,
          categoriesSelected: state.categoriesSelected,
          area: state.area,
          switchValue: state.switchValue,
        ),
      );

      // emit(GetCategoriesFailureState(message: e.failure.message));
    }
  }

  void getLanguages() async {
    try {
      // emit(GetStatesLoadingState());
      emit(
        ListBusinessState(
          isCategoriesLoading: state.isCategoriesLoading,
          isAreasLoading: state.isAreasLoading,
          isLanguagesLoading: true,
          languages: [],
          languagesSelected: [],
          categories: state.categories,
          areas: state.areas,
          categoriesSelected: state.categoriesSelected,
          area: state.area,
          switchValue: state.switchValue,
        ),
      );
      final result = await listOwnBusinessRepository.getLanguages();
      languages.addAll(result);
      emit(
        ListBusinessState(
          isCategoriesLoading: state.isCategoriesLoading,

          isAreasLoading: state.isAreasLoading,
          isLanguagesLoading: false,
          languages: result,
          languagesSelected: [],
          categories: state.categories,
          areas: state.areas,
          categoriesSelected: state.categoriesSelected,
          area: state.area,
          switchValue: state.switchValue,
        ),
      );

      //emit(GetStatesSuccessState(states: result.states));
    } on ApiException {
      emit(
        ListBusinessState(
          isCategoriesLoading: state.isCategoriesLoading,
          isAreasLoading: state.isAreasLoading,
          isLanguagesLoading: false,
          languages: state.languages,
          languagesSelected: [],
          categories: state.categories,
          areas: [],
          categoriesSelected: state.categoriesSelected,
          area: null,
          switchValue: state.switchValue,
        ),
      );
      //emit(GetStatesFailureState(message: e.failure.message));
    }
  }

  void changeSelectedCategories(List<String> newSelection) {
    // Avoid unnecessary rebuilds if nothing changed
    if (ListEquality().equals(newSelection, state.categoriesSelected)) return;

    emit(state.copyWith(categoriesSelected: newSelection));
  }

  void changeSelectedLanguages(List<String> newSelection) {
    // Avoid unnecessary rebuilds if nothing changed
    if (ListEquality().equals(newSelection, state.languagesSelected)) return;

    emit(state.copyWith(languagesSelected: newSelection));
  }

  void changeArea(String? value) {
    emit(state.copyWith(area: value));
  }

  void switchWebsiteValue(bool value) {
    emit(state.copyWith(switchValue: value));
  }

  Future<void> addBusinessFirstStep(FormData data) async {
    try {
      log(data.toString());
      emit(
        SendBusinessLoadingState(
          isCategoriesLoading: state.isCategoriesLoading,
          isLanguagesLoading: state.isLanguagesLoading,
          languages: state.languages,
          languagesSelected: state.languagesSelected,
          isAreasLoading: state.isAreasLoading,
          categories: state.categories,
          areas: state.areas,
          categoriesSelected: state.categoriesSelected,
          area: state.area,
          switchValue: state.switchValue,
          businessImage: state.businessImage,
          businessBackground: state.businessBackground,
        ),
      );
      await listOwnBusinessRepository.addBusinessFirstStep(data);

      emit(
        SendBusinessSuccessState(
          messge: "Business Data sent successfully",
          isCategoriesLoading: state.isCategoriesLoading,
          isLanguagesLoading: state.isLanguagesLoading,
          languages: state.languages,
          languagesSelected: state.languagesSelected,
          isAreasLoading: state.isAreasLoading,
          categories: state.categories,
          areas: state.areas,
          categoriesSelected: state.categoriesSelected,
          area: state.area,
          switchValue: state.switchValue,
          finalStep: false,
          businessImage: state.businessImage,
          businessBackground: state.businessBackground,
        ),
      );
    } on ApiException catch (e) {
      emit(
        SendBusinessFailureState(
          error: e.failure.message,
          isCategoriesLoading: state.isCategoriesLoading,
          isLanguagesLoading: state.isLanguagesLoading,
          languages: state.languages,
          languagesSelected: state.languagesSelected,
          isAreasLoading: state.isAreasLoading,
          categories: state.categories,
          areas: state.areas,
          categoriesSelected: state.categoriesSelected,
          area: state.area,
          switchValue: state.switchValue,
          businessImage: state.businessImage,
          businessBackground: state.businessBackground,
        ),
      );
    }
  }

  void addBusinessSecondStep(Map data) async {
    try {
      log(data.toString());
      emit(
        SendBusinessLoadingState(
          isCategoriesLoading: state.isCategoriesLoading,
          isLanguagesLoading: state.isLanguagesLoading,
          languages: state.languages,
          languagesSelected: state.languagesSelected,
          isAreasLoading: state.isAreasLoading,
          categories: state.categories,
          areas: state.areas,
          categoriesSelected: state.categoriesSelected,
          area: state.area,
          switchValue: state.switchValue,
          businessImage: state.businessImage,
          businessBackground: state.businessBackground,
        ),
      );
      await listOwnBusinessRepository.addBusinessSecondStep(data);

      emit(
        SendBusinessSuccessState(
          messge: "Business Data sent successfully",
          isCategoriesLoading: state.isCategoriesLoading,
          isLanguagesLoading: state.isLanguagesLoading,
          languages: state.languages,
          languagesSelected: state.languagesSelected,
          isAreasLoading: state.isAreasLoading,
          categories: state.categories,
          areas: state.areas,
          categoriesSelected: state.categoriesSelected,
          area: state.area,
          switchValue: state.switchValue,
          finalStep: false,
          businessImage: state.businessImage,
          businessBackground: state.businessBackground,
        ),
      );
    } on ApiException catch (e) {
      emit(
        SendBusinessFailureState(
          error: e.failure.message,
          isCategoriesLoading: state.isCategoriesLoading,
          isLanguagesLoading: state.isLanguagesLoading,
          languages: state.languages,
          languagesSelected: state.languagesSelected,
          isAreasLoading: state.isAreasLoading,
          categories: state.categories,
          areas: state.areas,
          categoriesSelected: state.categoriesSelected,
          area: state.area,
          switchValue: state.switchValue,
          businessImage: state.businessImage,
          businessBackground: state.businessBackground,
        ),
      );
    }
  }

  void submitBusiness(FormData data) async {
    try {
      log(data.toString());
      emit(
        SendBusinessLoadingState(
          isCategoriesLoading: state.isCategoriesLoading,
          isLanguagesLoading: state.isLanguagesLoading,
          languages: state.languages,
          languagesSelected: state.languagesSelected,
          isAreasLoading: state.isAreasLoading,
          categories: state.categories,
          areas: state.areas,
          categoriesSelected: state.categoriesSelected,
          area: state.area,
          switchValue: state.switchValue,
          businessImage: state.businessImage,
          businessBackground: state.businessBackground,
        ),
      );
      final result = await listOwnBusinessRepository.submitBusiness(data);
      // final vendorId = result["vendor"]["id"];
      emit(
        SendBusinessSuccessState(
          messge: result["message"],
          vendorId: result["vendor"]["id"],
          isCategoriesLoading: state.isCategoriesLoading,
          isLanguagesLoading: state.isLanguagesLoading,
          languages: state.languages,
          languagesSelected: state.languagesSelected,
          isAreasLoading: state.isAreasLoading,
          categories: state.categories,
          areas: state.areas,
          categoriesSelected: state.categoriesSelected,
          area: state.area,
          switchValue: state.switchValue,
          finalStep: true,
          businessImage: state.businessImage,
          businessBackground: state.businessBackground,
        ),
      );
    } on ApiException catch (e) {
      emit(
        SendBusinessFailureState(
          error: e.failure.message,
          isCategoriesLoading: state.isCategoriesLoading,
          isLanguagesLoading: state.isLanguagesLoading,
          languages: state.languages,
          languagesSelected: state.languagesSelected,
          isAreasLoading: state.isAreasLoading,
          categories: state.categories,
          areas: state.areas,
          categoriesSelected: state.categoriesSelected,
          area: state.area,
          switchValue: state.switchValue,
          businessImage: state.businessImage,
          businessBackground: state.businessBackground,
        ),
      );
    }
  }

  void chooseBusinessImage() async {
    final result = await pickFile();
    emit(state.copyWith(imageBusiness: result));
  }

  void chooseBusinessBackground() async {
    final result = await pickFile();
    emit(state.copyWith(backgroundBusiness: result));
  }
}
