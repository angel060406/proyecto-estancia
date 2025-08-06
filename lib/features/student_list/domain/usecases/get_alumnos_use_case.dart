import 'package:either_dart/either.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/alumno.dart';
import '../repositories/student_repository.dart';

class GetAlumnosUseCase implements UseCase<List<Alumno>, String> {
  final StudentRepository repository;

  GetAlumnosUseCase(this.repository);

  @override
  Future<Either<Failure, List<Alumno>>> call(String grupoId) async {
    return await repository.getAlumnos(grupoId);
  }
}