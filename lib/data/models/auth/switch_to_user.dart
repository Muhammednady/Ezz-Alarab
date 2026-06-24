// data/models/business/switch_to_user_model.dart
class SwitchToUserModel {
  final String? message;
  final SwitchToUserData? data;

  SwitchToUserModel({this.message, this.data});

  factory SwitchToUserModel.fromJson(Map<String, dynamic> json) {
    return SwitchToUserModel(
      message: json['message'] as String?,
      data:
          json['data'] != null ? SwitchToUserData.fromJson(json['data']) : null,
    );
  }
}

class SwitchToUserData {
  final UserData? userData;
  final String? token;

  SwitchToUserData({this.userData, this.token});

  factory SwitchToUserData.fromJson(Map<String, dynamic> json) {
    return SwitchToUserData(
      userData:
          json['user_data'] != null
              ? UserData.fromJson(json['user_data'])
              : null,
      token: json['token'] as String?,
    );
  }
}

class UserData {
  final int? id;
  final String? name;
  final String? email;
  final String? avatar;
  final bool? isVendor;
  final String? emailVerifiedAt;
  final String? createdAt;
  final String? updatedAt;

  UserData({
    this.id,
    this.name,
    this.email,
    this.avatar,
    this.isVendor,
    this.emailVerifiedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      id: json['id'] as int?,
      name: json['name'] as String?,
      email: json['email'] as String?,
      avatar: json['avatar'] as String?,
      isVendor: json['is_vendor'] as bool?,
      emailVerifiedAt: json['email_verified_at'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );
  }
}
