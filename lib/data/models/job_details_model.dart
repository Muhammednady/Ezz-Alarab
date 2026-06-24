class JobDetailsResponse {
  String? message;
  JobDetails? job;

  JobDetailsResponse({this.message, this.job});

  JobDetailsResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    job = json['job'] != null ? JobDetails.fromJson(json['job']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (job != null) {
      data['job'] = job!.toJson();
    }
    return data;
  }
}

class JobDetails {
  int? id;
  String? jobTitle;
  String? jobType;
  String? jobLocationType;
  String? logo;
  String? vendorName;
  String? stateName;
  String? salaryRange;
  String? description;
  String? status;
  VendorDetails? vendor;

  JobDetails({
    this.id,
    this.jobTitle,
    this.jobType,
    this.jobLocationType,
    this.logo,
    this.vendorName,
    this.stateName,
    this.salaryRange,
    this.description,
    this.status,
    this.vendor,
  });

  JobDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    jobTitle = json['job_title'];
    jobType = json['job_type'];
    jobLocationType = json['job_location_type'];
    logo = json['logo'];
    vendorName = json['vendor_name'];
    stateName = json['state_name'];
    salaryRange = json['salary_range'];
    description = json['description'];
    status = json['status'];
    vendor =
        json['vendor'] != null ? VendorDetails.fromJson(json['vendor']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['job_title'] = jobTitle;
    data['job_type'] = jobType;
    data['job_location_type'] = jobLocationType;
    data['logo'] = logo;
    data['vendor_name'] = vendorName;
    data['state_name'] = stateName;
    data['salary_range'] = salaryRange;
    data['description'] = description;
    data['status'] = status;
    if (vendor != null) {
      data['vendor'] = vendor!.toJson();
    }
    return data;
  }
}

class VendorDetails {
  int? id;
  String? businessName;
  List<VendorCategory>? categories;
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
  OpeningHours? openingHours;
  VendorLocation? location;
  VendorContact? contact;
  int? favoriteCount;
  double? averageRating;
  int? reviewCount;
  List<VendorReview>? reviews;

  VendorDetails({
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
    this.location,
    this.contact,
    this.favoriteCount,
    this.averageRating,
    this.reviewCount,
    this.reviews,
  });

  VendorDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    businessName = json['business_name'];
    if (json['categories'] != null) {
      categories = <VendorCategory>[];
      json['categories'].forEach((v) {
        categories!.add(VendorCategory.fromJson(v));
      });
    }
    serviceType = json['service_type'];
    yearsOfExperience = json['years_of_experience'];
    languages =
        json['languages'] != null ? List<String>.from(json['languages']) : null;
    instagram = json['instagram'];
    facebook = json['facebook'];
    website = json['website'];
    description = json['description'];
    state = json['state'];
    logo = json['logo'];
    background = json['background'];
    openingHours =
        json['opening_hours'] != null
            ? OpeningHours.fromJson(json['opening_hours'])
            : null;
    location =
        json['location'] != null
            ? VendorLocation.fromJson(json['location'])
            : null;
    contact =
        json['contact'] != null
            ? VendorContact.fromJson(json['contact'])
            : null;
    favoriteCount = json['favorite_count'];

    // Handle rating conversion
    if (json['average_rating'] != null) {
      if (json['average_rating'] is String) {
        averageRating = double.tryParse(json['average_rating'].toString());
      } else if (json['average_rating'] is int) {
        averageRating = (json['average_rating'] as int).toDouble();
      } else if (json['average_rating'] is double) {
        averageRating = json['average_rating'];
      }
    }

    reviewCount = json['review_count'];
    if (json['reviews'] != null) {
      reviews = <VendorReview>[];
      json['reviews'].forEach((v) {
        reviews!.add(VendorReview.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['business_name'] = businessName;
    if (categories != null) {
      data['categories'] = categories!.map((v) => v.toJson()).toList();
    }
    data['service_type'] = serviceType;
    data['years_of_experience'] = yearsOfExperience;
    data['languages'] = languages;
    data['instagram'] = instagram;
    data['facebook'] = facebook;
    data['website'] = website;
    data['description'] = description;
    data['state'] = state;
    data['logo'] = logo;
    data['background'] = background;
    if (openingHours != null) {
      data['opening_hours'] = openingHours!.toJson();
    }
    if (location != null) {
      data['location'] = location!.toJson();
    }
    if (contact != null) {
      data['contact'] = contact!.toJson();
    }
    data['favorite_count'] = favoriteCount;
    data['average_rating'] = averageRating;
    data['review_count'] = reviewCount;
    if (reviews != null) {
      data['reviews'] = reviews!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class VendorCategory {
  int? id;
  String? name;

  VendorCategory({this.id, this.name});

  VendorCategory.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['open_at'] = openAt;
    data['close_at'] = closeAt;
    return data;
  }
}

class VendorLocation {
  String? address;
  String? lat;
  String? lng;

  VendorLocation({this.address, this.lat, this.lng});

  VendorLocation.fromJson(Map<String, dynamic> json) {
    address = json['address'];
    lat = json['lat']?.toString();
    lng = json['lng']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['address'] = address;
    data['lat'] = lat;
    data['lng'] = lng;
    return data;
  }
}

class VendorContact {
  String? phone;
  String? whatsapp;
  String? email;

  VendorContact({this.phone, this.whatsapp, this.email});

  VendorContact.fromJson(Map<String, dynamic> json) {
    phone = json['phone'];
    whatsapp = json['whatsapp'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['phone'] = phone;
    data['whatsapp'] = whatsapp;
    data['email'] = email;
    return data;
  }
}

class VendorReview {
  int? id;
  String? userName;
  String? avatar;
  String? review;
  double? rating;

  VendorReview({this.id, this.userName, this.avatar, this.review, this.rating});

  VendorReview.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userName = json['user_name'];
    avatar = json['avatar'];
    review = json['review'];

    // Handle rating conversion
    if (json['rating'] != null) {
      if (json['rating'] is String) {
        rating = double.tryParse(json['rating'].toString());
      } else if (json['rating'] is int) {
        rating = (json['rating'] as int).toDouble();
      } else if (json['rating'] is double) {
        rating = json['rating'];
      }
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_name'] = userName;
    data['avatar'] = avatar;
    data['review'] = review;
    data['rating'] = rating;
    return data;
  }
}
