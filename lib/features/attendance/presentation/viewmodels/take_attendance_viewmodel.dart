import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/student_list/domain/entities/alumno.dart';
import 'package:flutter_application_1/features/student_list/domain/usecases/get_alumnos_use_case.dart';

enum TakeAttendanceStatus { initial, loading, loaded, error, saving }

class TakeAttendanceViewModel with ChangeNotifier {
  final GetAlumnosUseCase getAlumnosUseCase;

  TakeAttendanceViewModel({required this.getAlumnosUseCase});

  TakeAttendanceStatus _status = TakeAttendanceStatus.initial;
  List<Alumno> _alumnos = [];
  String _errorMessage = '';

  Map<String, String> _attendanceStatusMap = {};
  static const String defaultStatus = 'Presente';

  TakeAttendanceStatus get status => _status;
  List<Alumno> get alumnos => _alumnos;
  String get errorMessage => _errorMessage;
  Map<String, String> get attendanceStatusMap => _attendanceStatusMap;

  Future<void> fetchAlumnos(String grupoId) async {
    _status = TakeAttendanceStatus.loading;
    notifyListeners();

    final result = await getAlumnosUseCase(grupoId);

    result.fold(
      (failure) {
        _errorMessage = failure.message;
        _status = TakeAttendanceStatus.error;
      },
      (alumnosList) {
        _alumnos = alumnosList;
        _attendanceStatusMap = {
          for (var alumno in _alumnos) alumno.matricula: defaultStatus
        };
        _status = TakeAttendanceStatus.loaded;
      },
    );
    notifyListeners();
  }

  void updateStudentStatus(String matricula, String newStatus) {
    if (_attendanceStatusMap.containsKey(matricula)) {
      _attendanceStatusMap[matricula] = newStatus;
      notifyListeners();
    }
  }

  Future<void> saveAttendance() async {
    // --- CAMBIO CLAVE 1: No notificamos al final ---
    // Cambiamos el estado a 'saving' para que la UI pueda mostrar el spinner en el botón.
    _status = TakeAttendanceStatus.saving;
    notifyListeners();
    
    // Simulación de guardado.
    await Future.delayed(const Duration(milliseconds: 1500));
    
    // Al final del guardado, NO hacemos nada más. No cambiamos el estado
    // ni llamamos a notifyListeners(), porque para este punto, el ViewModel
    // ya habrá sido 'disposed' al cerrarse la pantalla.
  }
}