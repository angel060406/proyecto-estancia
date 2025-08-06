class Horario {
  final int dia;
  final String horaInicio;
  final String horaFin;

  Horario({
    required this.dia,
    required this.horaInicio,
    required this.horaFin,
  });

  String get nombreDia {
    switch (dia) {
      case 1: return 'Lunes';
      case 2: return 'Martes';
      case 3: return 'Miércoles';
      case 4: return 'Jueves';
      case 5: return 'Viernes';
      case 6: return 'Sábado';
      case 7: return 'Domingo';
      default: return 'N/A';
    }
  }
}