class LanguageModel {
  String? message;
  User? user;

  LanguageModel({this.message, this.user});

  LanguageModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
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
  String? avatar;
  bool? isVerified;
  bool? isVendor;
  bool? isBusinessActive;
  bool? isAdmin;
  String? language;
  LastLocation? lastLocation;

  User(
      {this.name,
      this.email,
      this.avatar,
      this.isVerified,
      this.isVendor,
      this.isBusinessActive,
      this.isAdmin,
      this.language,
      this.lastLocation});

  User.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    email = json['email'];
    avatar = json['avatar'];
    isVerified = json['is_verified'];
    isVendor = json['is_vendor'];
    isBusinessActive = json['is_business_active'];
    isAdmin = json['is_admin'];
    language = json['language'];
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
    data['language'] = this.language;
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