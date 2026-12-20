import 'package:dartz/dartz.dart';
import '../errors/exceptions.dart';
import '../errors/failures.dart';

Future<Either<Failure, T>> runRepoCall<T>(Future<T> Function() action) async {
  try {
    return Right(await action());
  } on AppAuthException catch (e) {
    return Left(AuthFailure(message: e.message));
  } on ServerException catch (e) {
    return Left(ServerFailure(message: e.message));
  } catch (e) {
    return Left(ServerFailure(message: 'Error inesperado: $e'));
  }
}
