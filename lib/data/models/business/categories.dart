// class CategoriesModel {
//   final String name;
//   final List<CategoryItemApi> items;

//   CategoriesModel({required this.name, required this.items});

//   factory CategoriesModel.fromJson(Map<String, dynamic> json) {
//     return CategoriesModel(
//       name: json['name'] ?? '',
//       items:
//           (json['items'] as List?)
//               ?.map((e) => CategoryItemApi.fromJson(e))
//               .toList() ??
//           [],
//     );
//   }
// }

// class CategoryItemApi {
//   final int id;
//   final String icon;
//   final String name;

//   CategoryItemApi({required this.id, required this.icon, required this.name});

//   factory CategoryItemApi.fromJson(Map<String, dynamic> json) {
//     return CategoryItemApi(
//       id: json['id'] ?? 0,
//       icon: json['icon'] ?? '',
//       name: json['name'] ?? '',
//     );
//   }
// }
