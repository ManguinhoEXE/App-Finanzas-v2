import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../../core/utils/date_utils.dart';
import '../entities/gasto.dart';
import '../repositories/gasto_repository.dart';

class ExportGastosParams extends Equatable {
  final DateTime start;
  final DateTime end;

  const ExportGastosParams({required this.start, required this.end});

  @override
  List<Object?> get props => [start, end];
}

class GetGastosForRangeUseCase implements UseCase<List<Gasto>, ExportGastosParams> {
  final GastoRepository repository;

  GetGastosForRangeUseCase(this.repository);

  @override
  Future<Either<Failure, List<Gasto>>> call(ExportGastosParams params) async {
    return await repository.getGastos(
      startDate: toIsoDate(params.start),
      endDate: toIsoDate(params.end),
    );
  }
}
