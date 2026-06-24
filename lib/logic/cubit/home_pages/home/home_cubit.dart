// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:bloc/bloc.dart';
import 'package:ezzalarab/core/classes/failure.dart';
import 'package:ezzalarab/data/models/banners_model.dart';
import 'package:ezzalarab/data/models/home_page/home/categories_list_model.dart';
import 'package:ezzalarab/data/models/home_page/home/states.dart';
import 'package:ezzalarab/data/repositories/home_page/home.dart';
import 'package:flutter/foundation.dart';
import 'package:meta/meta.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeRepository homeRepository;
  HomeCubit(this.homeRepository) : super(HomeInitial());

  // ✅ Helper method للـ safe emit
  void _safeEmit(HomeState state) {
    if (!isClosed) {
      emit(state);
    }
  }

  void getCategories() async {
    try {
      _safeEmit(GetCategoriesLoadingState());

      final result = await homeRepository.getCategories();

      // ✅ تحقق من isClosed بعد العمليات الطويلة (async)
      if (isClosed) return;

      _safeEmit(GetCategoriesSuccessState(categories: result.categories));
    } on ApiException catch (e) {
      _safeEmit(GetCategoriesFailureState(message: e.failure.message));
    }
  }

  int currentPage = 1;
  int lastPage = 1;
  bool isLoadingMore = false;
  List<Banner> banners = [];

  Future<void> getBanners({bool isLoadMore = false}) async {
    // ✅ تحقق من isClosed في البداية
    if (isClosed) return;
    if (isLoadingMore) return;
    if (isLoadMore && currentPage >= lastPage) return;

    try {
      if (!isLoadMore) {
        _safeEmit(GetBannersLoadingState());
      } else {
        isLoadingMore = true;
      }

      final result = await homeRepository.getBanners(page: currentPage);

      // ✅ تحقق من isClosed بعد العملية الـ async
      if (isClosed) {
        isLoadingMore = false;
        return;
      }

      lastPage = result.data!.meta!.pagination!.totalPages!;

      if (isLoadMore) {
        banners.addAll(result.data!.banners!);
      } else {
        banners = result.data!.banners!;
      }

      _safeEmit(GetBannersSuccessState(banners: banners));

      if (isLoadMore) isLoadingMore = false;
      currentPage++;
    } on ApiException catch (e) {
      isLoadingMore = false;
      _safeEmit(GetBannersFailureState(message: e.failure.message));
    }
  }

  final states = List<States>.empty(growable: true);

  //switch user
  void switchUser() {
    ///user/switch
  }

  @override
  Future<void> close() {
    // ✅ تنظيف الـ resources
    banners.clear();
    states.clear();
    isLoadingMore = false;
    return super.close();
  }
}
