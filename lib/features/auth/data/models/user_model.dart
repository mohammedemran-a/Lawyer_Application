import '../../domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.id,
    required super.name,
    required super.email,
    required super.userType,
    super.profileId,
    required super.isActive,
    required super.roles,
    super.profile,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int,
      name: json['name'] as String,
      email: json['email'] as String,
      userType: json['user_type'] as String,
      profileId: json['profile_id'] as int?,
      isActive: json['is_active'] == true,
      roles: List<String>.from(json['roles'] ?? []),
      profile: Map<String, dynamic>.from(json['profile'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'user_type': userType,
    'profile_id': profileId,
    'is_active': isActive,
    'roles': roles,
    'profile': profile,
  };
}
