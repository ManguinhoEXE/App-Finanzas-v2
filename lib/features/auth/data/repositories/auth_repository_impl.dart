import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/repo_call_runner.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, User>> signUp({
    required String name,
    required String password,
    required String email,
  }) {
    return runRepoCall(() => remoteDataSource.signUp(
          name: name,
          password: password,
          email: email,
        ));
  }

  @override
  Future<Either<Failure, User>> signInWithSupabase({
    required String email,
    required String password,
  }) {
    return runRepoCall(() => remoteDataSource.signInWithSupabase(
          email: email,
          password: password,
        ));
  }

  @override
  Future<Either<Failure, User>> signInLegacy({
    required String name,
    required String password,
  }) {
    return runRepoCall(() => remoteDataSource.signInLegacy(
          name: name,
          password: password,
        ));
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> addPartner(String friendCode) {
    return runRepoCall(() => remoteDataSource.addPartner(friendCode));
  }

  @override
  Future<Either<Failure, void>> removePartner() {
    return runRepoCall(() async {
      await remoteDataSource.removePartner();
    });
  }

  @override
  Future<User?> getCurrentUser() async {
    return await remoteDataSource.getCurrentUser();
  }

  @override
  Future<Either<Failure, void>> completeGuide() {
    return runRepoCall(() async {
      await remoteDataSource.completeGuide();
    });
  }

  @override
  Future<Either<Failure, void>> updateAccumulatedBalance(double balance) {
    return runRepoCall(() async {
      await remoteDataSource.updateAccumulatedBalance(balance);
    });
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> migrateUser({
    required int userId,
    required String password,
    required String email,
  }) {
    return runRepoCall(() => remoteDataSource.migrateUser(
          userId: userId,
          password: password,
          email: email,
        ));
  }

  @override
  Future<Either<Failure, void>> syncPasswordByEmail({
    required String email,
    required String newPassword,
  }) {
    return runRepoCall(() async {
      await remoteDataSource.syncPasswordByEmail(
        email: email,
        newPassword: newPassword,
      );
    });
  }
}
