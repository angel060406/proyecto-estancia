import 'dart:async';
import 'package:flutter/material.dart';
import 'dart:math';
import '../../domain/usecases/get_current_time_use_case.dart';

enum TimeStatus { initial, loading, loaded, error }

class AttendanceViewModel with ChangeNotifier {
  final GetCurrentTimeUseCase getCurrentTimeUseCase;

  AttendanceViewModel({required this.getCurrentTimeUseCase});

  TimeStatus _status = TimeStatus.initial;
  DateTime? _currentTime;
  String _errorMessage = '';
  Timer? _clockTimer;
  Timer? _retryTimer;
  
  static const String mexicoCityTimeZone = 'America/Mexico_City';

  TimeStatus get status => _status;
  DateTime? get currentTime => _currentTime;
  String get errorMessage => _errorMessage;

  Future<void> fetchCurrentTime() async {
    if (_status == TimeStatus.loading) return;

    _status = TimeStatus.loading;
    notifyListeners();

    _getTimeWithPersistentRetries();
  }

  Future<void> _getTimeWithPersistentRetries({int attempt = 0}) async {
    final result = await getCurrentTimeUseCase(mexicoCityTimeZone);

    bool success = false;
    result.fold(
      (failure) {
        _errorMessage = failure.message;
        _scheduleNextRetry(attempt + 1);
      },
      (time) {
        _currentTime = time;
        _status = TimeStatus.loaded;
        _startClock();
        success = true;
      },
    );

    if (success) {
      notifyListeners();
    } else if (attempt >= 4) {
      _status = TimeStatus.error;
      _retryTimer?.cancel();
      notifyListeners();
    }
  }

  void _scheduleNextRetry(int attempt) {
    _retryTimer?.cancel();

    const maxDelaySeconds = 15;
    final delayInSeconds = min(pow(2, attempt), maxDelaySeconds).toInt();
    final delay = Duration(seconds: delayInSeconds);

    _retryTimer = Timer(delay, () {
      if (_status != TimeStatus.loaded) {
        _getTimeWithPersistentRetries(attempt: attempt);
      }
    });
  }

  void _startClock() {
    _retryTimer?.cancel();
    _clockTimer?.cancel();
    _clockTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_currentTime != null) {
        _currentTime = _currentTime!.add(const Duration(seconds: 1));
        notifyListeners();
      }
    });
  }

  @override
  void dispose() {
    _clockTimer?.cancel();
    _retryTimer?.cancel();
    super.dispose();
  }
}