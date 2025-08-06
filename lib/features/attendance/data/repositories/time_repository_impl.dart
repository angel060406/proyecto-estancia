import 'dart:async';

import 'package:either_dart/either.dart';
import 'package:flutter_application_1/core/error/failure.dart';
import 'package:ntp/ntp.dart';
import '../../domain/repositories/time_repository.dart';

class TimeRepositoryImpl implements TimeRepository {

  @override
  Future<Either<Failure, DateTime>> getCurrentTime(String timeZone) async {
    try {
      final DateTime networkTimeUTC = await NTP.now().timeout(
        const Duration(seconds: 5),
        onTimeout: () => throw TimeoutException('La solicitud NTP superó el tiempo de espera.'),
      );

      const int mexicoCityOffsetSeconds = -21600;
      final DateTime mexicoCityTime = networkTimeUTC.add(const Duration(seconds: mexicoCityOffsetSeconds));

      return Right(mexicoCityTime);
      
    } catch (e) {
      return Left(NetworkFailure('No se pudo sincronizar la hora. Verifica tu conexión a red.'));
    }
  }
}