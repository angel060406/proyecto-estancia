import 'package:either_dart/either.dart';
import '../../../../core/error/failure.dart';
import '../../domain/entities/grupo.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasources/home_api_data_source.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeDataSource dataSource;

  HomeRepositoryImpl({required this.dataSource});

  @override
  Future<Either<Failure, List<Grupo>>> getGrupos(String docenteId, int periodoId) async {
    try {
      final grupos = await dataSource.getGrupos(docenteId, periodoId);
      return Right(grupos);
    } on ServerFailure catch (e) {
      return Left(e);
    } catch(e) {
      return Left(NetworkFailure('Error de red al obtener grupos.'));
    }
  }
}