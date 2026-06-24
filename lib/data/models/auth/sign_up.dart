class RegisterModel {
  String? token;
  String? message;
  User? user;

  RegisterModel({this.token, this.message, this.user});

  RegisterModel.fromJson(Map<String, dynamic> json) {
    token = json['token'];
    message = json['message'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['token'] = this.token;
    data['message'] = this.message;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    return data;
  }
}

class User {
  String? name;
  String? email;
  bool? isVendor;
  bool? isVerified;
  bool? isBusinessActive;
  String? avatar;
  String? language;
  bool? isAdmin;
  LastLocation? lastLocation;
  List? vendorInfo;

  User({
    this.name,
    this.email,
    this.isVendor,
    this.isAdmin,
    this.language,
    this.avatar,
    this.lastLocation,
    this.vendorInfo,
  });

  User.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    email = json['email'];
    avatar = json['avatar'];
    isVerified = json['is_verified'];
    isBusinessActive = json['is_business_active'];
    isVendor = json['is_vendor'];
    language = json['language'];
    isAdmin = json['is_admin'];
    lastLocation =
        json['last_location'] != null
            ? new LastLocation.fromJson(json['last_location'])
            : null;
    if (json['vendor_info'] != null) {
      vendorInfo = [];
      // json['vendor_info'].forEach((v) {
      //   vendorInfo!.add(new Null.fromJson(v));
      // });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['email'] = this.email;
    data["avatar"] = this.avatar;
    data["language"] = this.language;
    data['is_verified'] = this.isVerified;
    data['is_business_active'] = this.isBusinessActive;
    data['is_vendor'] = this.isVendor;
    data['is_admin'] = this.isAdmin;
    if (this.lastLocation != null) {
      data['last_location'] = this.lastLocation!.toJson();
    }
    if (this.vendorInfo != null) {
      data['vendor_info'] = [];
      //data['vendor_info'] = this.vendorInfo!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}


class LastLocation {
  double? lat;
  double? lng;

  LastLocation({this.lat, this.lng});

  LastLocation.fromJson(Map<String, dynamic> json) {
    lat = json['lat'] is String
        ? double.tryParse(json['lat'])
        : (json['lat'] as num?)?.toDouble();
    lng = json['lng'] is String
        ? double.tryParse(json['lng'])
        : (json['lng'] as num?)?.toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['lat'] = this.lat;
    data['lng'] = this.lng;
    return data;
  }
}
