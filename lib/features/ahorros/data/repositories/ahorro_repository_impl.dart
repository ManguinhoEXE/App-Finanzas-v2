import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/collections.dart';
import '../../../../core/utils/repo_call_runner.dart';
import '../../domain/entities/ahorro.dart';
import '../../domain/entities/movement.dart';
import '../../domain/repositories/ahorro_repository.dart';
import '../datasources/ahorro_remote_datasource.dart';

class AhorroRepositoryImpl implements AhorroRepository {
  final AhorroRemoteDataSource remoteDataSource;

  AhorroRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Ahorro>>> getAhorros() {
    return runRepoCall(() => remoteDataSource.getAhorros());
  }

  @override
  Future<Either<Failure, Ahorro>> getAhorro(int id) {
    return runRepoCall(() => remoteDataSource.getAhorro(id));
  }

  @override
  Future<Either<Failure, Ahorro>> createAhorro({
    required String name,
    String description = '',
    required double targetAmount,
    String currency = 'COP',
    String? deadline,
    bool isShared = false,
  }) {
    return runRepoCall(() => remoteDataSource.createAhorro(
          name: name,
          description: description,
          targetAmount: targetAmount,
          currency: currency,
          deadline: deadline,
          isShared: isShared,
        ));
  }

  @override
  Future<Either<Failure, Ahorro>> updateAhorro(int id, Map<String, dynamic> data) {
    return runRepoCall(() => remoteDataSource.updateAhorro(id, data));
  }

  @override
  Future<Either<Failure, void>> deleteAhorro(int id) {
    return runRepoCall(() async {
      await remoteDataSource.deleteAhorro(id);
    });
  }

  @override
  Future<Either<Failure, double>> getTotalAhorros() async {
    final result = await runRepoCall(() => remoteDataSource.getAhorros());
    return result.fold(
      (failure) => Left(failure),
      (ahorros) => Right(sumBy(ahorros, (a) => a.currentAmount)),
    );
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> deposit(int id, double amount, String description) {
    return runRepoCall(() => remoteDataSource.deposit(id, amount, description));
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> withdraw(int id, double amount, String description) {
    return runRepoCall(() => remoteDataSource.withdraw(id, amount, description));
  }

  @override
  Future<Either<Failure, List<Movement>>> getMovements(int id) {
    return runRepoCall(() => remoteDataSource.getMovements(id));
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> addParticipant(int id, int userId) {
    return runRepoCall(() => remoteDataSource.addParticipant(id, userId));
  }
}
