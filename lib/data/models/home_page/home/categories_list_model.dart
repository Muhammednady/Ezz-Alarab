class CategoriesModel {
  List<Categorry> categories = [];

  CategoriesModel.fromJson(List<Map<String, dynamic>> json) {
    categories = json.map((category) => Categorry.fromJson(category)).toList();
  }
}

class Categorry {
  int? id; // أضف الـ id عشان تستخدمه في الـ selectedCategoryIds
  String? name;
  List<Items>? items;

  Categorry({this.id, this.name, this.items});

  Categorry.fromJson(Map<String, dynamic> json) {
    id = json['id']; // مهم جداً
    name = json['name'];
    if (json['items'] != null) {
      items = <Items>[];
      json['items'].forEach((v) {
        items!.add(Items.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['name'] = name;
    if (items != null) {
      data['items'] = items!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Items {
  int? id;
  String? icon;
  String? name;

  Items({this.id, this.icon, this.name});

  Items.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    icon = json['icon'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['icon'] = icon;
    data['name'] = name;
    return data;
  }
}
