class UserModel {

  final int? id;
  final String? name;
  final String? email;
  final String? createdAt;
  final String? updatedAt;
  final bool? notificationsEnabled;
  final int? darkMode;
  final String? emailVerifiedAt;

  UserModel({
    this.id,
    this.name,
    this.email,
    this.createdAt,
    this.updatedAt,
    this.notificationsEnabled,
    this.darkMode,
    this.emailVerifiedAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      notificationsEnabled: json['notifications_enabled'],
      darkMode: json['dark_mode'],
      emailVerifiedAt: json['email_verified_at'],
    );
  }
}
