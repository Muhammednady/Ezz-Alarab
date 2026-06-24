class FavoritesModel {
  bool? success;
  List<Service>? data;

  FavoritesModel({this.success, this.data});

  FavoritesModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = <Service>[];
    if ((json['data'] as List).isNotEmpty) {
      json['data'].forEach((v) {
        data!.add(new Service.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Service {
  // int? id;
  // String? businessName;
  // String? category;
  // String? serviceType;
  // String? description;
  // String? state;
  // String? logo;
  // OpeningHours? openingHours;
  // Location? location;
  // Contact? contact;
  // int? favoriteCount;
  // int? averageRating;
  // int? reviewCount;
  // List<Reviews>? reviews;
  // List<String>? images;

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
  String? background;
    bool? isPartner;
  OpeningHours? openingHours;
  Location? location;
  Contact? contact;
  int? favoriteCount;
  double? averageRating;
  int? reviewCount;
  List<Reviews>? reviews;


  Service({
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
      this.isPartner,
      this.openingHours,
      this.location,
      this.contact,
      this.favoriteCount,
      this.averageRating,
      this.reviewCount,
      this.reviews
  });

  Service.fromJson(Map<String, dynamic> json) {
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
    logo = json['logo'].toString();
    background = json['background'].toString();
      isPartner = json["is_partner"];
    openingHours = json['opening_hours'] != null
        ? new OpeningHours.fromJson(json['opening_hours'])
        : null;
    location = json['location'] != null
        ? new Location.fromJson(json['location'])
        : null;
    contact =
        json['contact'] != null ? new Contact.fromJson(json['contact']) : null;
    favoriteCount = json['favorite_count'];
    averageRating = double.parse(json['average_rating'].toString());
    reviewCount = json['review_count'];
    if (json['reviews'] != null) {
      reviews = <Reviews>[];
      json['reviews'].forEach((v) {
        reviews!.add(new Reviews.fromJson(v));
      });
    }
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
    data['background'] = this.background;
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
  String? lat;
  String? lng;

  Location({this.address, this.lat, this.lng});

  Location.fromJson(Map<String, dynamic> json) {
    address = json['address'];
    lat = json['lat'];
    lng = json['lng'];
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

class Reviews {
  int? id;
  String? userName;
  String? avatar;
  String? review;
  double? rating;

  Reviews({this.id, this.userName, this.avatar, this.review, this.rating});

  Reviews.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userName = json['user_name'];
    avatar = json['avatar'];
    review = json['review'];
    rating = double.parse(json['rating'].toString());
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_name'] = this.userName;
    data['avatar'] = this.avatar;
    data['review'] = this.review;
    data['rating'] = this.rating;
    return data;
  }
}
