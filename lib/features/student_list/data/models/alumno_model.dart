import '../../domain/entities/alumno.dart';

class AlumnoModel extends Alumno {
  AlumnoModel({
    required super.matricula,
    required super.nombreCompleto,
    required super.tutor,
  });

  factory AlumnoModel.fromJson(Map<String, dynamic> json) {
    return AlumnoModel(
      matricula: json['Matricula'] ?? 'Sin matrícula',
      nombreCompleto: json['Nombre'] ?? 'Sin nombre',
      tutor: json['Tutor'] ?? 'Sin tutor asignado',
    );
  }
}