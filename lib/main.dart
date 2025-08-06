import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';

// Core
import 'package:flutter_application_1/core/theme/app_theme.dart';
import 'package:flutter_application_1/core/routing/app_router.dart';
import 'package:flutter_application_1/injection_container.dart' as di;

// ViewModels
import 'package:flutter_application_1/features/authentication/presentation/viewmodels/auth_viewmodel.dart';
import 'package:flutter_application_1/features/attendance/presentation/viewmodels/attendance_viewmodel.dart';
import 'package:flutter_application_1/features/home/presentation/viewmodels/home_viewmodel.dart';
import 'package:flutter_application_1/features/student_list/presentation/viewmodels/student_list_viewmodel.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('es_ES', null);
  await di.init();
  
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => di.locator<AuthViewModel>()),
        ChangeNotifierProvider(create: (_) => di.locator<AttendanceViewModel>()),
        ChangeNotifierProxyProvider<AuthViewModel, HomeViewModel>(
          create: (_) => di.locator<HomeViewModel>(),
          update: (_, authViewModel, previousHomeViewModel) =>
              previousHomeViewModel!..update(authViewModel),
        ),
        ChangeNotifierProvider(create: (_) => di.locator<StudentListViewModel>()),
      ],
      child: const AsistenciasApp(),
    ),
  );
}

class AsistenciasApp extends StatelessWidget {
  const AsistenciasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestión de Asistencias',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: Routes.authWrapper,
      onGenerateRoute: AppRouter.onGenerateRoute,
    );
  }
}