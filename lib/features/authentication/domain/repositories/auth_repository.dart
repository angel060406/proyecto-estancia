import 'package:either_dart/either.dart';
import '../../../../core/error/failure.dart';
import '../entities/usuario.dart';

abstract class AuthRepository {
  Future<Either<Failure, Usuario>> login(String user, String password);
  Future<Either<Failure, void>> logout();
  Future<Either<Failure, Usuario>> getCurrentUser();
}