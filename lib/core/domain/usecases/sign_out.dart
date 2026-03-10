import 'package:dartz/dartz.dart';
import '../failures/failures.dart';
import '../repositories/auth_repository.dart';

/// Use case for user sign out
class SignOut {
  final AuthRepository repository;

  SignOut(this.repository);

  /// Execute the use case
  /// Returns Either<Failure, void>
  Future<Either<Failure, void>> call() async {
    return await repository.signOut();
  }
}
