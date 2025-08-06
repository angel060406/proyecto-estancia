import 'package:either_dart/either.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/grupo.dart';
import '../repositories/home_repository.dart';

class GetGruposUseCase implements UseCase<List<Grupo>, GetGruposParams> {
  final HomeRepository repository;

  GetGruposUseCase(this.repository);

  @override
  Future<Either<Failure, List<Grupo>>> call(GetGruposParams params) async {
    return await repository.getGrupos(params.docenteId, params.periodoId);
  }
}

class GetGruposParams {
  final String docenteId;
  final int periodoId;

  GetGruposParams({required this.docenteId, required this.periodoId});
}