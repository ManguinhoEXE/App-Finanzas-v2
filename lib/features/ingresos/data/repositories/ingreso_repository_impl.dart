import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/repo_call_runner.dart';
import '../../domain/entities/ingreso.dart';
import '../../domain/repositories/ingreso_repository.dart';
import '../datasources/ingreso_remote_datasource.dart';

class IngresoRepositoryImpl implements IngresoRepository {
  final IngresoRemoteDataSource remoteDataSource;

  IngresoRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Ingreso>>> getIngresos({String? startDate, String? endDate}) {
    return runRepoCall(() => remoteDataSource.getIngresos(startDate: startDate, endDate: endDate));
  }

  @override
  Future<Either<Failure, Ingreso>> getIngreso(int id) {
    return runRepoCall(() => remoteDataSource.getIngreso(id));
  }

  @override
  Future<Either<Failure, Ingreso>> createIngreso({
    required String categoria,
    required String fecha,
    required String descripcion,
    required double valor,
  }) {
    return runRepoCall(() => remoteDataSource.createIngreso(
          categoria: categoria,
          fecha: fecha,
          descripcion: descripcion,
          valor: valor,
        ));
  }

  @override
  Future<Either<Failure, Ingreso>> updateIngreso(int id, Map<String, dynamic> data) {
    return runRepoCall(() => remoteDataSource.updateIngreso(id, data));
  }
}
