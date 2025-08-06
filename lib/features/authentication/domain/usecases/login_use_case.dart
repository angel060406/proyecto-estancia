import 'package:either_dart/either.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/usuario.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase implements UseCase<Usuario, LoginParams> {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  @override
  Future<Either<Failure, Usuario>> call(LoginParams params) async {
    return await repository.login(params.user, params.password);
  }
}

class LoginParams {
  final String user;
  final String password;

  LoginParams({required this.user, required this.password});
}