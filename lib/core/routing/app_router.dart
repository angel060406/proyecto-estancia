import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/attendance/presentation/viewmodels/take_attendance_viewmodel.dart';
import 'package:provider/provider.dart';
import '../../features/attendance/presentation/screens/take_attendance_screen.dart';
import '../../features/authentication/presentation/screens/auth_wrapper.dart';
import '../../features/home/domain/entities/grupo.dart';
import '../../features/student_list/presentation/screens/alumnos_screen.dart';
import '../../injection_container.dart' as di;

class Routes {
  static const String authWrapper = '/';
  static const String alumnos = '/alumnos';
  static const String takeAttendance = '/take-attendance';
}

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.authWrapper:
        return MaterialPageRoute(builder: (_) => const AuthWrapper());
      
      case Routes.alumnos:
        final grupo = settings.arguments as Grupo;
        return MaterialPageRoute(builder: (_) => AlumnosScreen(grupo: grupo));

      case Routes.takeAttendance:
        final grupo = settings.arguments as Grupo;
        return MaterialPageRoute(
          builder: (_) => ChangeNotifierProvider<TakeAttendanceViewModel>(
            create: (_) => di.locator<TakeAttendanceViewModel>(),
            child: TakeAttendanceScreen(grupo: grupo),
          ),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('Ruta no encontrada: ${settings.name}')),
          ),
        );
    }
  }
}