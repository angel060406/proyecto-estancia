import 'package:either_dart/either.dart';
import '../../../../core/error/failure.dart';
import '../entities/alumno.dart';

abstract class StudentRepository {
  Future<Either<Failure, List<Alumno>>> getAlumnos(String grupoId);
}