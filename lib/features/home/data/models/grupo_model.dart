import 'dart:convert';
import '../../domain/entities/grupo.dart';
import '../../domain/entities/horario.dart';

class GrupoModel extends Grupo {
  GrupoModel({
    required super.grupoID,
    required super.nombreMateria,
    required super.claveMateria,
    required super.horarios,
  });

  factory GrupoModel.fromJson(Map<String, dynamic> json) {
    List<Horario> parsedHorarios = [];
    if (json['Horarios'] is String && json['Horarios'].isNotEmpty) {
      try {
        final List<dynamic> horariosJson = jsonDecode(json['Horarios']);
        parsedHorarios = horariosJson.map((h) {
          return Horario(
            dia: h['Dia'] ?? 0,
            horaInicio: h['HoraInicio'] ?? '',
            horaFin: h['HoraFin'] ?? '',
          );
        }).toList();
      } catch (e) {
        // Ignorar errores de parseo de JSON en horarios
      }
    }

    return GrupoModel(
      grupoID: json['GrupoID'] ?? '',
      nombreMateria: json['Materia'] ?? 'Sin nombre',
      claveMateria: json['Grupo'] ?? 'Sin clave',
      horarios: parsedHorarios,
    );
  }
}