import 'package:equatable/equatable.dart';
import '../entities/balance_info.dart';

class CalculateBalanceParams extends Equatable {
  final double gastosTotal;
  final double ingresosTotal;

  const CalculateBalanceParams({
    required this.gastosTotal,
    required this.ingresosTotal,
  });

  @override
  List<Object?> get props => [gastosTotal, ingresosTotal];
}

class CalculateBalanceUseCase {
  BalanceInfo call(CalculateBalanceParams params) {
    return BalanceInfo(
      showBalance: true,
      balance: params.ingresosTotal - params.gastosTotal,
    );
  }
}
