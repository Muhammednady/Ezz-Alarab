// class SocialLoginModel {
//   User? user;
//   String? accessToken;
//   String? tokenType;

//   SocialLoginModel({this.user, this.accessToken, this.tokenType});

//   SocialLoginModel.fromJson(Map<String, dynamic> json) {
//     user = json['user'] != null ? new User.fromJson(json['user']) : null;
//     accessToken = json['access_token'];
//     tokenType = json['token_type'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this.user != null) {
//       data['user'] = this.user!.toJson();
//     }
//     data['access_token'] = this.accessToken;
//     data['token_type'] = this.tokenType;
//     return data;
//   }
// }

// class User {
//   String? name;
//   String? email;
//   String? avatar;
//   bool? isVendor;
//   bool? isAdmin;
//   LastLocation? lastLocation;
//   List? vendorInfo;

//   User({
//     this.name,
//     this.email,
//     this.avatar,
//     this.isVendor,
//     this.isAdmin,
//     this.lastLocation,
//     this.vendorInfo,
//   });

//   User.fromJson(Map<String, dynamic> json) {
//     name = json['name'];
//     email = json['email'];
//     avatar = json['avatar'];
//     isVendor = json['is_vendor'];
//     isAdmin = json['is_admin'];
//     lastLocation =
//         json['last_location'] != null
//             ? new LastLocation.fromJson(json['last_location'])
//             : null;
//     if (json['vendor_info'] != null) {
//       vendorInfo = [];
//       // json['vendor_info'].forEach((v) {
//       //   vendorInfo!.add(new Null.fromJson(v));
//       // });
//     }
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['name'] = this.name;
//     data['email'] = this.email;
//     data['avatar'] = this.avatar;
//     data['is_vendor'] = this.isVendor;
//     data['is_admin'] = this.isAdmin;
//     if (this.lastLocation != null) {
//       data['last_location'] = this.lastLocation!.toJson();
//     }
//     if (this.vendorInfo != null) {
//       this.vendorInfo = [];
//       //data['vendor_info'] = this.vendorInfo!.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }

// class LastLocation {
//   String? lat;
//   String? lng;

//   LastLocation({this.lat, this.lng});

//   LastLocation.fromJson(Map<String, dynamic> json) {
//     lat = json['lat'];
//     lng = json['lng'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['lat'] = this.lat;
//     data['lng'] = this.lng;
//     return data;
//   }
// }




class SocialLoginModel {
  String? token;
  String? message;
  User? user;

  SocialLoginModel({this.token, this.message, this.user});

  SocialLoginModel.fromJson(Map<String, dynamic> json) {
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
  String? avatar;
  bool? isVerified;
  bool? isVendor;
  bool? isBusinessActive;
  bool? isAdmin;
  LastLocation? lastLocation;

  User(
      {this.name,
      this.email,
      this.avatar,
      this.isVerified,
      this.isVendor,
      this.isBusinessActive,
      this.isAdmin,
      this.lastLocation});

  User.fromJson(Map<String, dynamic> json) {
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