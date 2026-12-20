import '../../domain/entities/movement.dart';

class MovementModel extends Movement {
  const MovementModel({
    required super.id,
    required super.goalId,
    required super.userId,
    required super.userName,
    required super.type,
    required super.amount,
    required super.description,
    required super.createdAt,
  });

  factory MovementModel.fromJson(Map<String, dynamic> json) {
    return MovementModel(
      id: json['id'] ?? 0,
      goalId: json['goal'] ?? 0,
      userId: json['user'] ?? 0,
      userName: json['user_name'] ?? '',
      type: json['type'] ?? '',
      amount: double.tryParse(json['amount']?.toString() ?? '0') ?? 0,
      description: json['description'] ?? '',
      createdAt: json['created_at'] ?? '',
    );
  }
}
