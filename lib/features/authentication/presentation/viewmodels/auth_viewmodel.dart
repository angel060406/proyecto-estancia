import 'package:flutter/material.dart';
import '../../domain/entities/usuario.dart';
import '../../domain/usecases/get_current_user_use_case.dart';
import '../../domain/usecases/login_use_case.dart';
import '../../domain/usecases/logout_use_case.dart';
import '../../../../core/usecase/usecase.dart';

enum AuthStatus { authenticated, unauthenticated, loading, error, initial }

class AuthViewModel with ChangeNotifier {
  final LoginUseCase loginUseCase;
  final GetCurrentUserUseCase getCurrentUserUseCase;
  final LogoutUseCase logoutUseCase;

  AuthViewModel({
    required this.loginUseCase,
    required this.getCurrentUserUseCase,
    required this.logoutUseCase,
  });

  AuthStatus _status = AuthStatus.initial;
  Usuario? _currentUser;
  String _errorMessage = '';

  AuthStatus get status => _status;
  Usuario? get currentUser => _currentUser;
  String get errorMessage => _errorMessage;

  Future<void> checkAuthStatus() async {
    _status = AuthStatus.loading;
    notifyListeners();
    final result = await getCurrentUserUseCase(NoParams());
    result.fold(
      (failure) {
        _status = AuthStatus.unauthenticated;
      },
      (usuario) {
        _currentUser = usuario;
        _status = AuthStatus.authenticated;
      },
    );
    notifyListeners();
  }

  Future<void> login(String user, String password) async {
    _status = AuthStatus.loading;
    notifyListeners();
    final result = await loginUseCase(LoginParams(user: user, password: password));
    result.fold(
      (failure) {
        _errorMessage = failure.message;
        _status = AuthStatus.error;
      },
      (usuario) {
        _currentUser = usuario;
        _status = AuthStatus.authenticated;
      },
    );
    notifyListeners();
  }

  Future<void> logout() async {
    await logoutUseCase(NoParams());
    _currentUser = null;
    _status = AuthStatus.unauthenticated;
    notifyListeners();
  }
}