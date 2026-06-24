class localServicesModel {
  String? image;
  String? title;
  String? description;
  String? route;

  localServicesModel({this.image, this.title, this.route, this.description});

  localServicesModel.fromJson(Map<String, dynamic> json) {
    image = json['image'];
    title = json['title'];
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['image'] = image;
    data['title'] = title;
    data['description'] = description;
    return data;
  }
}

class LocalFilterModel {
  final String title;
  final String route;

  LocalFilterModel({required this.title, required this.route});
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['title'] = title;
    data['route'] = route;
    return data;
  }
}
