import 'package:equatable/equatable.dart';

class Movement extends Equatable {
  final int id;
  final int goalId;
  final int userId;
  final String userName;
  final String type;
  final double amount;
  final String description;
  final String createdAt;

  const Movement({
    required this.id,
    required this.goalId,
    required this.userId,
    required this.userName,
    required this.type,
    required this.amount,
    required this.description,
    required this.createdAt,
  });

  bool get isDeposit => type == 'DEPOSIT';

  @override
  List<Object?> get props => [id, goalId, userId, userName, type, amount, description, createdAt];
}
