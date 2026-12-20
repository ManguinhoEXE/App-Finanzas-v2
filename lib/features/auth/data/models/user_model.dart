import '../../domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.id,
    required super.name,
    required super.friendCode,
    super.guide,
    super.accumulatedBalance,
    super.migrated,
    super.authUserId,
    super.email,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      friendCode: json['friend_code'] ?? '',
      guide: json['guide'],
      accumulatedBalance: (json['accumulated_balance'] as num?)?.toDouble() ?? 0,
      migrated: json['migrated'] == true,
      authUserId: json['auth_user_id'] as String?,
      email: json['email'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'friend_code': friendCode,
      'guide': guide,
      'accumulated_balance': accumulatedBalance,
      'migrated': migrated,
      'auth_user_id': authUserId,
      'email': email,
    };
  }
}
