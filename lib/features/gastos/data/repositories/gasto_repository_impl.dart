import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/repo_call_runner.dart';
import '../../domain/entities/gasto.dart';
import '../../domain/repositories/gasto_repository.dart';
import '../datasources/gasto_remote_datasource.dart';

class GastoRepositoryImpl implements GastoRepository {
  final GastoRemoteDataSource remoteDataSource;

  GastoRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Gasto>>> getGastos({String? startDate, String? endDate}) {
    return runRepoCall(() => remoteDataSource.getGastos(startDate: startDate, endDate: endDate));
  }

  @override
  Future<Either<Failure, Gasto>> getGasto(int id) {
    return runRepoCall(() => remoteDataSource.getGasto(id));
  }

  @override
  Future<Either<Failure, Gasto>> createGasto({
    required String categoria,
    required String fecha,
    required String descripcion,
    required double valor,
    bool compartido = false,
  }) {
    return runRepoCall(() => remoteDataSource.createGasto(
          categoria: categoria,
          fecha: fecha,
          descripcion: descripcion,
          valor: valor,
          compartido: compartido,
        ));
  }

  @override
  Future<Either<Failure, Gasto>> updateGasto(int id, Map<String, dynamic> data) {
    return runRepoCall(() => remoteDataSource.updateGasto(id, data));
  }
}
