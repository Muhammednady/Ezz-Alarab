import 'package:ezzalarab/data/models/business/insights.dart';
import 'package:ezzalarab/data/providers/business/insghts.dart';

class InsightsRepository {
  final InsightsProvider insightsProvider;

  InsightsRepository({required this.insightsProvider});

  Future<InsightsModel> getBusinessInsights() async {
    try {
      final result = await insightsProvider.fetchBusinessInsights();
      return result;
    } catch (e) {
      rethrow;
    }
  }
}
