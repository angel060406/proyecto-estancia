import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/api_constants.dart';
import '../models/usuario_model.dart';
import '../../../../core/error/failure.dart';

abstract class AuthDataSource {
  Future<UsuarioModel> login(String user, String password);
  Future<void> logout();
  Future<UsuarioModel> getCurrentUser();
}

class AuthApiDataSourceImpl implements AuthDataSource {
  final http.Client client;
  final SharedPreferences sharedPreferences;

  AuthApiDataSourceImpl({required this.client, required this.sharedPreferences});

  @override
  Future<UsuarioModel> login(String user, String password) async {
    final response = await client.post(
      Uri.parse(ApiConstants.baseUrl + ApiConstants.loginEndpoint),
      body: {'usuario': user, 'password': password},
    ).timeout(const Duration(seconds: 15));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data is Map<String, dynamic> && data.containsKey('DocenteID')) {
        final usuarioModel = UsuarioModel.fromJson(data);
        await sharedPreferences.setString('cached_user', json.encode(data));
        return usuarioModel;
      } else {
        throw ServerFailure('Credenciales incorrectas');
      }
    } else {
      throw ServerFailure('Error del servidor: ${response.statusCode}');
    }
  }
  
  @override
  Future<void> logout() async {
    await sharedPreferences.remove('cached_user');
  }
  
  @override
  Future<UsuarioModel> getCurrentUser() async {
    final jsonString = sharedPreferences.getString('cached_user');
    if (jsonString != null) {
      return UsuarioModel.fromJson(json.decode(jsonString));
    } else {
      throw CacheFailure('No hay usuario en caché');
    }
  }
}