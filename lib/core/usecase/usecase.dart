import 'package:flutter_application_1/core/error/failure.dart';
import 'package:either_dart/either.dart';

abstract class UseCase<U, P> {
  Future<Either<Failure, U>> call(P params);
}

class NoParams {}