import 'package:either_dart/either.dart';
import 'package:flutter_application_1/core/error/failure.dart';
import '../../domain/entities/usuario.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_api_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthDataSource dataSource;

  AuthRepositoryImpl({required this.dataSource});

  @override
  Future<Either<Failure, Usuario>> login(String user, String password) async {
    try {
      final usuarioModel = await dataSource.login(user, password);
      return Right(usuarioModel);
    } on ServerFailure catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(NetworkFailure('Error de conexión'));
    }
  }
  
  @override
  Future<Either<Failure, void>> logout() async {
     try {
      await dataSource.logout();
      return const Right(null);
    } on CacheFailure catch(e){
      return Left(CacheFailure(e.message));
    }
  }
  
  @override
  Future<Either<Failure, Usuario>> getCurrentUser() async {
    try {
      final usuarioModel = await dataSource.getCurrentUser();
      return Right(usuarioModel);
    } on CacheFailure catch(e) {
      return Left(CacheFailure(e.message));
    }
  }
}