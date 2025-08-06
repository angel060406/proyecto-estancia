import 'package:either_dart/either.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/usuario.dart';
import '../repositories/auth_repository.dart';

class GetCurrentUserUseCase implements UseCase<Usuario, NoParams> {
  final AuthRepository repository;

  GetCurrentUserUseCase(this.repository);

  @override
  Future<Either<Failure, Usuario>> call(NoParams params) async {
    return await repository.getCurrentUser();
  }
}