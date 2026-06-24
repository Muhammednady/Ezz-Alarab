class ReviewResponseModel {
  String? message;
  ReviewData? review;

  ReviewResponseModel({this.message, this.review});

  ReviewResponseModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    review =
        json['review'] != null ? ReviewData.fromJson(json['review']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (review != null) {
      data['review'] = review!.toJson();
    }
    return data;
  }
}

class ReviewData {
  List<ReviewItem>? items;
  ReviewMeta? meta;

  ReviewData({this.items, this.meta});

  ReviewData.fromJson(Map<String, dynamic> json) {
    if (json['items'] != null) {
      items = <ReviewItem>[];
      json['items'].forEach((v) {
        items!.add(ReviewItem.fromJson(v));
      });
    }
    meta = json['meta'] != null ? ReviewMeta.fromJson(json['meta']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (items != null) {
      data['items'] = items!.map((v) => v.toJson()).toList();
    }
    if (meta != null) {
      data['meta'] = meta!.toJson();
    }
    return data;
  }
}

class ReviewItem {
  int? id;
  double? rating;
  String? review;
  String? createdAt;
  String? updatedAt;
  ReviewUser? user;

  ReviewItem({
    this.id,
    this.rating,
    this.review,
    this.createdAt,
    this.updatedAt,
    this.user,
  });

  ReviewItem.fromJson(Map<String, dynamic> json) {
    id = json['id'];

    // ✅ الحل: تحويل آمن من String أو int أو double إلى double
    if (json['rating'] != null) {
      if (json['rating'] is String) {
        rating = double.tryParse(json['rating'].toString());
      } else if (json['rating'] is int) {
        rating = (json['rating'] as int).toDouble();
      } else if (json['rating'] is double) {
        rating = json['rating'];
      }
    }

    review = json['review'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    user = json['user'] != null ? ReviewUser.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['rating'] = rating;
    data['review'] = review;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    return data;
  }
}

class ReviewUser {
  String? name;
  String? email;
  String? phone;
  String? avatar;
  bool? isVerified;
  bool? isVendor;
  bool? isBusinessActive;
  bool? isAdmin;
  String? language;
  LastLocation? lastLocation;

  ReviewUser({
    this.name,
    this.email,
    this.phone,
    this.avatar,
    this.isVerified,
    this.isVendor,
    this.isBusinessActive,
    this.isAdmin,
    this.language,
    this.lastLocation,
  });

  ReviewUser.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    email = json['email'];
    phone = json['phone'];
    avatar = json['avatar'];
    isVerified = json['is_verified'];
    isVendor = json['is_vendor'];
    isBusinessActive = json['is_business_active'];
    isAdmin = json['is_admin'];
    language = json['language'];
    lastLocation =
        json['last_location'] != null
            ? LastLocation.fromJson(json['last_location'])
            : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['email'] = email;
    data['phone'] = phone;
    data['avatar'] = avatar;
    data['is_verified'] = isVerified;
    data['is_vendor'] = isVendor;
    data['is_business_active'] = isBusinessActive;
    data['is_admin'] = isAdmin;
    data['language'] = language;
    if (lastLocation != null) {
      data['last_location'] = lastLocation!.toJson();
    }
    return data;
  }
}

class LastLocation {
  double? lat;
  double? lng;

  LastLocation({this.lat, this.lng});

  LastLocation.fromJson(Map<String, dynamic> json) {
    // ✅ تحويل آمن للـ coordinates أيضاً
    if (json['lat'] != null) {
      if (json['lat'] is String) {
        lat = double.tryParse(json['lat'].toString());
      } else {
        lat = (json['lat'] as num?)?.toDouble();
      }
    }

    if (json['lng'] != null) {
      if (json['lng'] is String) {
        lng = double.tryParse(json['lng'].toString());
      } else {
        lng = (json['lng'] as num?)?.toDouble();
      }
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['lat'] = lat;
    data['lng'] = lng;
    return data;
  }
}

class ReviewMeta {
  Pagination? pagination;
  MetaLinks? links;

  ReviewMeta({this.pagination, this.links});

  ReviewMeta.fromJson(Map<String, dynamic> json) {
    pagination =
        json['pagination'] != null
            ? Pagination.fromJson(json['pagination'])
            : null;
    links = json['links'] != null ? MetaLinks.fromJson(json['links']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (pagination != null) {
      data['pagination'] = pagination!.toJson();
    }
    if (links != null) {
      data['links'] = links!.toJson();
    }
    return data;
  }
}

class Pagination {
  int? total;
  int? count;
  int? perPage;
  int? currentPage;
  int? totalPages;

  Pagination({
    this.total,
    this.count,
    this.perPage,
    this.currentPage,
    this.totalPages,
  });

  Pagination.fromJson(Map<String, dynamic> json) {
    total = json['total'];
    count = json['count'];
    perPage = json['per_page'];
    currentPage = json['current_page'];
    totalPages = json['total_pages'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['total'] = total;
    data['count'] = count;
    data['per_page'] = perPage;
    data['current_page'] = currentPage;
    data['total_pages'] = totalPages;
    return data;
  }
}

class MetaLinks {
  String? self;
  String? first;
  String? last;
  String? next;
  String? prev;

  MetaLinks({this.self, this.first, this.last, this.next, this.prev});

  MetaLinks.fromJson(Map<String, dynamic> json) {
    self = json['self'];
    first = json['first'];
    last = json['last'];
    next = json['next'];
    prev = json['prev'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['self'] = self;
    data['first'] = first;
    data['last'] = last;
    data['next'] = next;
    data['prev'] = prev;
    return data;
  }
}
