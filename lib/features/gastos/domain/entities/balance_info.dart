import 'package:equatable/equatable.dart';

class BalanceInfo extends Equatable {
  final double balance;
  final bool showBalance;

  const BalanceInfo({required this.balance, required this.showBalance});

  @override
  List<Object?> get props => [balance, showBalance];
}
