import 'package:flutter/material.dart';
import '../../domain/entities/grupo.dart';
import '../../domain/usecases/get_grupos_use_case.dart';
import '../../../authentication/presentation/viewmodels/auth_viewmodel.dart';

enum HomeStatus { initial, loading, loaded, error }

class HomeViewModel with ChangeNotifier {
  final GetGruposUseCase getGruposUseCase;
  AuthViewModel? _authViewModel;

  HomeViewModel({required this.getGruposUseCase});

  HomeStatus _status = HomeStatus.initial;
  List<Grupo> _grupos = [];
  String _errorMessage = '';

  HomeStatus get status => _status;
  List<Grupo> get grupos => _grupos;
  String get errorMessage => _errorMessage;

  void update(AuthViewModel authViewModel) {
    if (_authViewModel?.status != authViewModel.status) {
      _authViewModel = authViewModel;
      
      if (authViewModel.status == AuthStatus.authenticated) {
        fetchGrupos();
      } 
      else if (authViewModel.status == AuthStatus.unauthenticated) {
        _clearData();
      }
    }
  }

  Future<void> fetchGrupos() async {
    if (_status == HomeStatus.loading) return;

    final currentUser = _authViewModel?.currentUser;
    if (currentUser == null) {
      _errorMessage = "No se puede cargar la información sin un usuario autenticado.";
      _status = HomeStatus.error;
      notifyListeners();
      return;
    }
    
    _status = HomeStatus.loading;
    notifyListeners();

    final params = GetGruposParams(
      docenteId: currentUser.docenteID,
      periodoId: currentUser.periodoID,
    );
    final result = await getGruposUseCase(params);

    result.fold(
      (failure) {
        _errorMessage = failure.message;
        _status = HomeStatus.error;
      },
      (gruposList) {
        _grupos = gruposList;
        _status = HomeStatus.loaded;
      },
    );
    notifyListeners();
  }
  
  void _clearData() {
    _grupos = [];
    _status = HomeStatus.initial;
    notifyListeners();
  }
}