class SwitchBusinessModel {
  String? message;
  Data? data;

  SwitchBusinessModel({this.message, this.data});

  SwitchBusinessModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  CurrentVendor? currentVendor;
  UserData? userData;
  Insights? insights;
  List<AllVendors>? allVendors;

  Data({this.currentVendor, this.userData, this.insights, this.allVendors});

  Data.fromJson(Map<String, dynamic> json) {
    currentVendor = json['current_vendor'] != null
        ? new CurrentVendor.fromJson(json['current_vendor'])
        : null;
    userData = json['user_data'] != null
        ? new UserData.fromJson(json['user_data'])
        : null;
    insights = json['insights'] != null
        ? new Insights.fromJson(json['insights'])
        : null;
    if (json['all_vendors'] != null) {
      allVendors = <AllVendors>[];
      json['all_vendors'].forEach((v) {
        allVendors!.add(new AllVendors.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.currentVendor != null) {
      data['current_vendor'] = this.currentVendor!.toJson();
    }
    if (this.userData != null) {
      data['user_data'] = this.userData!.toJson();
    }
    if (this.insights != null) {
      data['insights'] = this.insights!.toJson();
    }
    if (this.allVendors != null) {
      data['all_vendors'] = this.allVendors!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CurrentVendor {
  int? id;
  String? businessName;
  List<Categories>? categories;
  String? serviceType;
  String? yearsOfExperience;
  List<String>? languages;
  String? instagram;
  String? facebook;
  String? website;
  String? description;
  String? state;
  String? logo;
  OpeningHours? openingHours;
  Location? location;
  Contact? contact;
  int? favoriteCount;
  int? averageRating;
  int? reviewCount;
  List? reviews;
  List? images;

  CurrentVendor(
      {this.id,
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
      this.openingHours,
      this.location,
      this.contact,
      this.favoriteCount,
      this.averageRating,
      this.reviewCount,
      this.reviews,
      this.images});

  CurrentVendor.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    businessName = json['business_name'];
    if (json['categories'] != null) {
      categories = <Categories>[];
      json['categories'].forEach((v) {
        categories!.add(new Categories.fromJson(v));
      });
    }
    serviceType = json['service_type'];
    yearsOfExperience = json['years_of_experience'];
    languages = json['languages'].cast<String>();
    instagram = json['instagram'];
    facebook = json['facebook'];
    website = json['website'];
    description = json['description'];
    state = json['state'];
    logo = json['logo'];
    openingHours = json['opening_hours'] != null
        ? new OpeningHours.fromJson(json['opening_hours'])
        : null;
    location = json['location'] != null
        ? new Location.fromJson(json['location'])
        : null;
    contact =
        json['contact'] != null ? new Contact.fromJson(json['contact']) : null;
    favoriteCount = json['favorite_count'];
    averageRating = json['average_rating'];
    reviewCount = json['review_count'];
    // if (json['reviews'] != null) {
    //   reviews = <Null>[];
    //   json['reviews'].forEach((v) {
    //     reviews!.add(new Null.fromJson(v));
    //   });
    // }
    // if (json['images'] != null) {
    //   images = <Null>[];
    //   json['images'].forEach((v) {
    //     images!.add(new Null.fromJson(v));
    //   });
    // }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['business_name'] = this.businessName;
    if (this.categories != null) {
      data['categories'] = this.categories!.map((v) => v.toJson()).toList();
    }
    data['service_type'] = this.serviceType;
    data['years_of_experience'] = this.yearsOfExperience;
    data['languages'] = this.languages;
    data['instagram'] = this.instagram;
    data['facebook'] = this.facebook;
    data['website'] = this.website;
    data['description'] = this.description;
    data['state'] = this.state;
    data['logo'] = this.logo;
    if (this.openingHours != null) {
      data['opening_hours'] = this.openingHours!.toJson();
    }
    if (this.location != null) {
      data['location'] = this.location!.toJson();
    }
    if (this.contact != null) {
      data['contact'] = this.contact!.toJson();
    }
    data['favorite_count'] = this.favoriteCount;
    data['average_rating'] = this.averageRating;
    data['review_count'] = this.reviewCount;
    if (this.reviews != null) {
      data['reviews'] = this.reviews!.map((v) => v.toJson()).toList();
    }
    if (this.images != null) {
      data['images'] = this.images!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Categories {
  int? id;
  String? name;

  Categories({this.id, this.name});

  Categories.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    return data;
  }
}

class OpeningHours {
  String? openAt;
  String? closeAt;

  OpeningHours({this.openAt, this.closeAt});

  OpeningHours.fromJson(Map<String, dynamic> json) {
    openAt = json['open_at'];
    closeAt = json['close_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['open_at'] = this.openAt;
    data['close_at'] = this.closeAt;
    return data;
  }
}

class Location {
  String? address;
  double? lat;
  double? lng;

  Location({this.address, this.lat, this.lng});

  Location.fromJson(Map<String, dynamic> json) {
    address = json['address'];
    lat = json['lat'] is String
        ? double.tryParse(json['lat'])
        : (json['lat'] as num?)?.toDouble();
    lng = json['lng'] is String
        ? double.tryParse(json['lng'])
        : (json['lng'] as num?)?.toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['address'] = this.address;
    data['lat'] = this.lat;
    data['lng'] = this.lng;
    return data;
  }
}

class Contact {
  String? phone;
  String? whatsapp;
  String? email;

  Contact({this.phone, this.whatsapp, this.email});

  Contact.fromJson(Map<String, dynamic> json) {
    phone = json['phone'];
    whatsapp = json['whatsapp'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['phone'] = this.phone;
    data['whatsapp'] = this.whatsapp;
    data['email'] = this.email;
    return data;
  }
}

class UserData {
  String? name;
  String? email;
  String? avatar;
  bool? isVerified;
  bool? isVendor;
  bool? isBusinessActive;
  bool? isAdmin;
  LastLocation? lastLocation;

  UserData(
      {this.name,
      this.email,
      this.avatar,
      this.isVerified,
      this.isVendor,
      this.isBusinessActive,
      this.isAdmin,
      this.lastLocation});

  UserData.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    email = json['email'];
    avatar = json['avatar'];
    isVerified = json['is_verified'];
    isVendor = json['is_vendor'];
    isBusinessActive = json['is_business_active'];
    isAdmin = json['is_admin'];
    lastLocation = json['last_location'] != null
        ? new LastLocation.fromJson(json['last_location'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['email'] = this.email;
    data['avatar'] = this.avatar;
    data['is_verified'] = this.isVerified;
    data['is_vendor'] = this.isVendor;
    data['is_business_active'] = this.isBusinessActive;
    data['is_admin'] = this.isAdmin;
    if (this.lastLocation != null) {
      data['last_location'] = this.lastLocation!.toJson();
    }
    return data;
  }
}

class LastLocation {
  String? lat;
  String? lng;

  LastLocation({this.lat, this.lng});

  LastLocation.fromJson(Map<String, dynamic> json) {
    lat = json['lat'];
    lng = json['lng'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['lat'] = this.lat;
    data['lng'] = this.lng;
    return data;
  }
}

class Insights {
  double? likes;
  double? views;
  AverageViews? averageViews;

  Insights({this.likes, this.views, this.averageViews});

  Insights.fromJson(Map<String, dynamic> json) {
    likes = json['likes'];
    views = json['views'];
    averageViews = json['average_views'] != null
        ? new AverageViews.fromJson(json['average_views'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['likes'] = this.likes;
    data['views'] = this.views;
    if (this.averageViews != null) {
      data['average_views'] = this.averageViews!.toJson();
    }
    return data;
  }
}

class AverageViews {
  String? type;
  List<int>? days;

  AverageViews({this.type, this.days});

  AverageViews.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    days = json['days'].cast<int>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['type'] = this.type;
    data['days'] = this.days;
    return data;
  }
}

class AllVendors {
  int? id;
  String? businessName;

  AllVendors({this.id, this.businessName});

  AllVendors.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    businessName = json['business_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['business_name'] = this.businessName;
    return data;
  }
}