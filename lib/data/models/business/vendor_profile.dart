class VendorProfileModel {
  final String message;
  final VendorData vendor;

  VendorProfileModel({required this.message, required this.vendor});

  factory VendorProfileModel.fromJson(Map<String, dynamic> json) {
    return VendorProfileModel(
      message: json['message'] ?? '',
      vendor: VendorData.fromJson(json['vendor'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {'message': message, 'vendor': vendor.toJson()};
  }
}

class VendorData {
  final int? id;
  final String? businessName;
  final List<CategoryItem>? categories;
  final String? serviceType;
  final String? yearsOfExperience;
  final List<String>? languages;
  final String? instagram;
  final String? facebook;
  final String? website;
  final String? description;
  final StateItem? state;
  final String? logo;
  final String? background;
  final OpeningHours? openingHours;
  final String? businessLocationAddress;
  final String? lat;
  final String? lng;
  final String? phoneNumber;
  final String? emailAddress;
  final String? whatsappPhoneNumber;

  VendorData({
    this.id,
    this.businessName,
    this.categories,
    this.serviceType,
    this.yearsOfExperience,
    this.languages,
    this.instagram,
    this.facebook,
    this.website,
    this.description,
    this.state,
    this.logo,
    this.background,
    this.openingHours,
    this.businessLocationAddress,
    this.lat,
    this.lng,
    this.phoneNumber,
    this.emailAddress,
    this.whatsappPhoneNumber,
  });

  factory VendorData.fromJson(Map<String, dynamic> json) {
    return VendorData(
      id: json['id'],
      businessName: json['business_name'],
      categories:
          json['categories'] != null
              ? (json['categories'] as List)
                  .map((e) => CategoryItem.fromJson(e))
                  .toList()
              : null,
      serviceType: json['service_type'],
      yearsOfExperience: json['years_of_experience'],
      // هنا الحل 👇
      languages:
          json['languages'] != null
              ? (json['languages'] as List).map((e) {
                // لو Map ناخد الـ translated
                if (e is Map<String, dynamic>) {
                  return e['translated']?.toString() ??
                      e['key']?.toString() ??
                      '';
                }
                // لو String نرجعه زي ما هو
                return e.toString();
              }).toList()
              : null,
      instagram: json['instagram'],
      facebook: json['facebook'],
      website: json['website'],
      description: json['description'],
      state: json['state'] != null ? StateItem.fromJson(json['state']) : null,
      logo: json['logo'],
      background: json['background'],
      openingHours:
          json['opening_hours'] != null
              ? OpeningHours.fromJson(json['opening_hours'])
              : null,
      businessLocationAddress: json['business_location_address'],
      lat: json['lat'],
      lng: json['lng'],
      phoneNumber: json['phone_number'],
      emailAddress: json['email_address'],
      whatsappPhoneNumber: json['whatsapp_phone_number'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'business_name': businessName,
      'categories': categories?.map((e) => e.toJson()).toList(),
      'service_type': serviceType,
      'years_of_experience': yearsOfExperience,
      'languages': languages,
      'instagram': instagram,
      'facebook': facebook,
      'website': website,
      'description': description,
      'state': state?.toJson(),
      'logo': logo,
      'background': background,
      'opening_hours': openingHours?.toJson(),
      'business_location_address': businessLocationAddress,
      'lat': lat,
      'lng': lng,
      'phone_number': phoneNumber,
      'email_address': emailAddress,
      'whatsapp_phone_number': whatsappPhoneNumber,
    };
  }
}

class CategoryItem {
  final int id;
  final String name;

  CategoryItem({required this.id, required this.name});

  factory CategoryItem.fromJson(Map<String, dynamic> json) {
    return CategoryItem(id: json['id'] ?? 0, name: json['name'] ?? '');
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}

class StateItem {
  final int id;
  final String name;

  StateItem({required this.id, required this.name});

  factory StateItem.fromJson(Map<String, dynamic> json) {
    return StateItem(id: json['id'] ?? 0, name: json['name'] ?? '');
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}

class OpeningHours {
  final String? openAt;
  final String? closeAt;

  OpeningHours({this.openAt, this.closeAt});

  factory OpeningHours.fromJson(Map<String, dynamic> json) {
    return OpeningHours(openAt: json['open_at'], closeAt: json['close_at']);
  }

  Map<String, dynamic> toJson() {
    return {'open_at': openAt, 'close_at': closeAt};
  }
}
