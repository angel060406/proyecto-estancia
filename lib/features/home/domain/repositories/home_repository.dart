import 'package:either_dart/either.dart';
import '../../../../core/error/failure.dart';
import '../entities/grupo.dart';

abstract class HomeRepository {
  Future<Either<Failure, List<Grupo>>> getGrupos(String docenteId, int periodoId);
}