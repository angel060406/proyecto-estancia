import 'package:either_dart/either.dart';
import '../../../../core/error/failure.dart';

abstract class TimeRepository {
  Future<Either<Failure, DateTime>> getCurrentTime(String timeZone);
}