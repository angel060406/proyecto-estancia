import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/failure.dart';
import '../models/alumno_model.dart';

abstract class StudentDataSource {
  Future<List<AlumnoModel>> getAlumnos(String grupoId);
}

class StudentApiDataSourceImpl implements StudentDataSource {
  final http.Client client;

  StudentApiDataSourceImpl({required this.client});

  @override
  Future<List<AlumnoModel>> getAlumnos(String grupoId) async {
    final response = await client.post(
      Uri.parse(ApiConstants.baseUrl + ApiConstants.listaAlumnosGrupoEndpoint),
      body: {'GrupoID': grupoId},
    ).timeout(const Duration(seconds: 15));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      if (data is Map<String, dynamic> && data['status'] == true) {
        if (data['lista'] is List) {
          final List<dynamic> alumnosList = data['lista'];
          return alumnosList.map((item) => AlumnoModel.fromJson(item)).toList();
        }
      }
      return [];
    } else {
      throw ServerFailure('Error del servidor al obtener alumnos: ${response.statusCode}');
    }
  }
}