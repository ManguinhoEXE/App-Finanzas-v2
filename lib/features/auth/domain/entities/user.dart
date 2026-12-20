import 'package:equatable/equatable.dart';

class User extends Equatable {
  final int id;
  final String name;
  final String friendCode;
  final int? guide;
  final double accumulatedBalance;
  final bool migrated;
  final String? authUserId;
  final String? email;

  const User({
    required this.id,
    required this.name,
    required this.friendCode,
    this.guide,
    this.accumulatedBalance = 0,
    this.migrated = false,
    this.authUserId,
    this.email,
  });

  @override
  List<Object?> get props => [id, name, friendCode, guide, accumulatedBalance, migrated, authUserId, email];
}
