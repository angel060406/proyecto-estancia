import 'horario.dart';

class Grupo {
  final String grupoID;
  final String nombreMateria;
  final String claveMateria;
  final List<Horario> horarios;

  Grupo({
    required this.grupoID,
    required this.nombreMateria,
    required this.claveMateria,
    required this.horarios,
  });
}