import 'package:either_dart/either.dart';
import 'package:flutter_application_1/core/error/failure.dart';
import 'package:flutter_application_1/core/usecase/usecase.dart';
import '../repositories/time_repository.dart';

class GetCurrentTimeUseCase implements UseCase<DateTime, String> {
  final TimeRepository repository;

  GetCurrentTimeUseCase(this.repository);

  @override
  Future<Either<Failure, DateTime>> call(String timeZone) async {
    return await repository.getCurrentTime(timeZone);
  }
}