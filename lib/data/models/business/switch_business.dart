class SwitchBusinessModel {
  final String? message;
  final SwitchData? data;

  SwitchBusinessModel({this.message, this.data});

  factory SwitchBusinessModel.fromJson(Map<String, dynamic> json) {
    return SwitchBusinessModel(
      message: json['message'] as String?,
      data: json['data'] != null ? SwitchData.fromJson(json['data']) : null,
    );
  }
}

class SwitchData {
  final UserData? userData;

  SwitchData({this.userData});

  factory SwitchData.fromJson(Map<String, dynamic> json) {
    return SwitchData(
      userData:
          json['user_data'] != null
              ? UserData.fromJson(json['user_data'])
              : null,
    );
  }
}

class UserData {
  final int? id;
  final String? name;
  final String? email;
  final String? emailVerifiedAt;
  final String? createdAt;
  final String? updatedAt;

  UserData({
    this.id,
    this.name,
    this.email,
    this.emailVerifiedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      id: json['id'] as int?,
      name: json['name'] as String?,
      email: json['email'] as String?,
      emailVerifiedAt: json['email_verified_at'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );
  }
}
