import 'dart:developer';
import 'package:bloc/bloc.dart';
import '../../../core/classes/failure.dart';
import '../../../data/models/services.dart';
import '../../../data/repositories/services_filter.dart';
import 'filteration_state.dart';


class ServicesFilterCubit extends Cubit<ServicesFilterState> {
  ServicesFilterRepository servicesFilterRepository;
  ServicesFilterCubit({required this.servicesFilterRepository})
    : super(GetServicesFilterLoadingState());
  late int lastpage;

  void getServices({
    required int pageNo,
    required int? state,
    required int? rating,
    required int? categoryId,
  }) async {
    try {
      emit(GetServicesFilterLoadingState());
      final response = await servicesFilterRepository.getServices(
        pageNo: pageNo,
        state: state,
        rating: rating,
        categoryId: categoryId
      );
      lastpage = response.meta!.pagination!.totalPages!;
      emit(GetServicesFiltersuccesState(services: response.items!));
    } on ApiException catch (e) {
      emit(GetServicesFilterFAilureState(message: e.failure.message));
    }
  }

  getMoreServices({
    required int pageNo,
    required int? state,
    required int? rating,
    required int? categoryId,
  }) async {
    final moreServices = await servicesFilterRepository.getServices(
      pageNo: pageNo,
      state: state,
      rating: rating,
      categoryId:categoryId
    );

    List<Item> items = (this.state as GetServicesFiltersuccesState).services;
    items.addAll(moreServices.items!);
    log(items.length.toString());
    emit(GetServicesFiltersuccesState(services: items));
  }

  void clearAllServices(){
    emit(GetServicesFiltersuccesState(services: []));
  }
}
