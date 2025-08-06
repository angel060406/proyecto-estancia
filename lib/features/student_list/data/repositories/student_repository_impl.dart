import 'package:either_dart/either.dart';
import '../../../../core/error/failure.dart';
import '../../domain/entities/alumno.dart';
import '../../domain/repositories/student_repository.dart';
import '../datasources/student_api_data_source.dart';

class StudentRepositoryImpl implements StudentRepository {
  final StudentDataSource dataSource;

  StudentRepositoryImpl({required this.dataSource});

  @override
  Future<Either<Failure, List<Alumno>>> getAlumnos(String grupoId) async {
    try {
      final alumnos = await dataSource.getAlumnos(grupoId);
      return Right(alumnos);
    } on ServerFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(NetworkFailure('Error de red al obtener alumnos.'));
    }
  }
}