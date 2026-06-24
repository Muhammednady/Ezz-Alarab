import 'package:ezzalarab/data/models/business/insights.dart'
    show InsightsModel;
import 'package:ezzalarab/data/repositories/business/insghts.dart';
import 'package:ezzalarab/logic/cubit/insghts/insghts_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class InsightsCubit extends Cubit<InsightsState> {
  final InsightsRepository insightsRepository;

  InsightsCubit({required this.insightsRepository}) : super(InsightsInitial());

  Future<void> getBusinessInsights() async {
    try {
      emit(InsightsLoading());

      final InsightsModel insights =
          await insightsRepository.getBusinessInsights();

      emit(InsightsLoaded(insights));
    } catch (e) {
      emit(InsightsError(e.toString()));
    }
  }

  void refreshInsights() {
    getBusinessInsights();
  }
}
