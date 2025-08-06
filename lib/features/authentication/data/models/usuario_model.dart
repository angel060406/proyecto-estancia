import '../../domain/entities/usuario.dart';

class UsuarioModel extends Usuario {
  UsuarioModel({
    required super.docenteID,
    required super.nombreCompleto,
    required super.periodoID,
    required super.accountName,
    required super.carrera,
    required super.email,
  });

  factory UsuarioModel.fromJson(Map<String, dynamic> json) {
    return UsuarioModel(
      docenteID: json['DocenteID'] ?? '',
      nombreCompleto: json['Nombre'] ?? 'Sin nombre',
      periodoID: json['PeriodoID'] ?? 0,
      accountName: json['AccountName'] ?? 'N/A',
      carrera: json['Carrera'] ?? 'N/A',
      email: json['EMail'] ?? 'N/A',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'DocenteID': docenteID,
      'Nombre': nombreCompleto,
      'PeriodoID': periodoID,
      'AccountName': accountName,
      'Carrera': carrera,
      'EMail': email,
    };
  }
}