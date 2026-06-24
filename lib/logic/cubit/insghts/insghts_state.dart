import 'package:ezzalarab/data/models/business/insights.dart';

abstract class InsightsState {}

class InsightsInitial extends InsightsState {}

class InsightsLoading extends InsightsState {}

class InsightsLoaded extends InsightsState {
  final InsightsModel insights;

  InsightsLoaded(this.insights);
}

class InsightsError extends InsightsState {
  final String message;

  InsightsError(this.message);
}
