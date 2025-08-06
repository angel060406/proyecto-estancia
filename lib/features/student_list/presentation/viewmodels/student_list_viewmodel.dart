import 'package:flutter/material.dart';
import '../../domain/entities/alumno.dart';
import '../../domain/usecases/get_alumnos_use_case.dart';

enum AttendanceStatus { sinMarcar, presente, falta, retardo, permiso }

enum StudentListStatus { initial, loading, loaded, error }

class StudentListViewModel with ChangeNotifier {
  final GetAlumnosUseCase getAlumnosUseCase;

  StudentListViewModel({required this.getAlumnosUseCase});

  StudentListStatus _status = StudentListStatus.initial;
  List<Alumno> _alumnos = [];
  String _errorMessage = '';

  Map<String, AttendanceStatus> _asistencias = {};

  StudentListStatus get status => _status;
  List<Alumno> get alumnos => _alumnos;
  String get errorMessage => _errorMessage;
  Map<String, AttendanceStatus> get asistencias => _asistencias;

  Future<void> fetchAlumnos(String grupoId) async {
    _status = StudentListStatus.loading;
    notifyListeners();

    final result = await getAlumnosUseCase(grupoId);

    result.fold(
      (failure) {
        _errorMessage = failure.message;
        _status = StudentListStatus.error;
      },
      (alumnosList) {
        _alumnos = alumnosList;
        _asistencias = {
          for (var alumno in alumnosList) alumno.matricula: AttendanceStatus.sinMarcar
        };
        _status = StudentListStatus.loaded;
      },
    );
    notifyListeners();
  }
  
  void marcarAsistencia(String matricula, AttendanceStatus status) {
    if (_asistencias.containsKey(matricula)) {
      _asistencias[matricula] = status;
      notifyListeners();
    }
  }

  Future<bool> guardarAsistencias() async {
    // ignore: avoid_print
    print("Guardando asistencias...");
    // ignore: avoid_print
    print(_asistencias);
    await Future.delayed(const Duration(seconds: 1)); // Simula una llamada de red
    return true;
  }
}