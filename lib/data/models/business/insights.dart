class InsightsModel {
  final String message;
  final InsightsData data;

  InsightsModel({required this.message, required this.data});

  factory InsightsModel.fromJson(Map<String, dynamic> json) {
    return InsightsModel(
      message: json['message'] ?? '',
      data: InsightsData.fromJson(json['data'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {'message': message, 'data': data.toJson()};
  }
}

class InsightsData {
  final double likes;
  final double views;
  final AverageViews averageViews;

  InsightsData({
    required this.likes,
    required this.views,
    required this.averageViews,
  });

  factory InsightsData.fromJson(Map<String, dynamic> json) {
    return InsightsData(
      likes: (json['likes'] ?? 0).toDouble(),
      views: (json['views'] ?? 0).toDouble(),
      averageViews: AverageViews.fromJson(json['average_views'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'likes': likes,
      'views': views,
      'average_views': averageViews.toJson(),
    };
  }
}

class AverageViews {
  final String type;
  final List<int> days;

  AverageViews({required this.type, required this.days});

  factory AverageViews.fromJson(Map<String, dynamic> json) {
    return AverageViews(
      type: json['type'] ?? 'weekly',
      days: List<int>.from(json['days'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {'type': type, 'days': days};
  }
}
