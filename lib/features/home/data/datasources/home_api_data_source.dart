import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/failure.dart';
import '../models/grupo_model.dart';

abstract class HomeDataSource {
  Future<List<GrupoModel>> getGrupos(String docenteId, int periodoId);
}

class HomeApiDataSourceImpl implements HomeDataSource {
  final http.Client client;

  HomeApiDataSourceImpl({required this.client});

  @override
  Future<List<GrupoModel>> getGrupos(String docenteId, int periodoId) async {
    final response = await client.post(
      Uri.parse(ApiConstants.baseUrl + ApiConstants.listaGrupoDocenteEndpoint),
      body: {
        'DocenteID': docenteId,
        'PeriodoID': periodoId.toString(),
      },
    ).timeout(const Duration(seconds: 15));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      if (data is Map<String, dynamic> && data['status'] == true) {
        if (data['grupos'] is List) {
          final List<dynamic> gruposList = data['grupos'];
          return gruposList.map((item) => GrupoModel.fromJson(item)).toList();
        } else {
          return [];
        }
      } else if (data is Map<String, dynamic> && data['status'] == false) {
        throw ServerFailure(data['message'] ?? 'Error desconocido desde la API');
      } else {
        throw ServerFailure('Formato de respuesta inesperado.');
      }
    } else {
      throw ServerFailure('Error del servidor: ${response.statusCode}');
    }
  }
}