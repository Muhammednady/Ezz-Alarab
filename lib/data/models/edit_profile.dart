class EditProfileModel {
  String? message;
  User? user;

  EditProfileModel({this.message, this.user});

  EditProfileModel.fromJson(Map<String, dynamic> json) {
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
  String? phone;
  String? avatar;
  bool? isVendor;
  bool? isAdmin;
  LastLocation? lastLocation;
  List? vendorInfo;

  User({
    this.name,
    this.email,
    this.phone,
    this.avatar,
    this.isVendor,
    this.isAdmin,
    this.lastLocation,
    this.vendorInfo,
  });

  User.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    email = json['email'];
    phone = json['phone'];
    avatar = json['avatar'];
    isVendor = json['is_vendor'];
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
    data['phone'] = this.phone;
    data['avatar'] = this.avatar;
    data['is_vendor'] = this.isVendor;
    data['is_admin'] = this.isAdmin;
    if (this.lastLocation != null) {
      data['last_location'] = this.lastLocation!.toJson();
    }
    if (this.vendorInfo != null) {
      this.vendorInfo = [];
      //data['vendor_info'] = this.vendorInfo!.map((v) => v.toJson()).toList();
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
