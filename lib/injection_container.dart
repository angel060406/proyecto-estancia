import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

// Authentication
import 'package:flutter_application_1/features/authentication/data/datasources/auth_api_data_source.dart';
import 'package:flutter_application_1/features/authentication/data/repositories/auth_repository_impl.dart';
import 'package:flutter_application_1/features/authentication/domain/repositories/auth_repository.dart';
import 'package:flutter_application_1/features/authentication/domain/usecases/get_current_user_use_case.dart';
import 'package:flutter_application_1/features/authentication/domain/usecases/login_use_case.dart';
import 'package:flutter_application_1/features/authentication/domain/usecases/logout_use_case.dart';
import 'package:flutter_application_1/features/authentication/presentation/viewmodels/auth_viewmodel.dart';

// Home
import 'package:flutter_application_1/features/home/data/datasources/home_api_data_source.dart';
import 'package:flutter_application_1/features/home/data/repositories/home_repository_impl.dart';
import 'package:flutter_application_1/features/home/domain/repositories/home_repository.dart';
import 'package:flutter_application_1/features/home/domain/usecases/get_grupos_use_case.dart';
import 'package:flutter_application_1/features/home/presentation/viewmodels/home_viewmodel.dart';

// Student List
import 'package:flutter_application_1/features/student_list/data/datasources/student_api_data_source.dart';
import 'package:flutter_application_1/features/student_list/data/repositories/student_repository_impl.dart';
import 'package:flutter_application_1/features/student_list/domain/repositories/student_repository.dart';
import 'package:flutter_application_1/features/student_list/domain/usecases/get_alumnos_use_case.dart';
import 'package:flutter_application_1/features/student_list/presentation/viewmodels/student_list_viewmodel.dart';

// Attendance
import 'package:flutter_application_1/features/attendance/data/repositories/time_repository_impl.dart';
import 'package:flutter_application_1/features/attendance/domain/repositories/time_repository.dart';
import 'package:flutter_application_1/features/attendance/domain/usecases/get_current_time_use_case.dart';
import 'package:flutter_application_1/features/attendance/presentation/viewmodels/attendance_viewmodel.dart';
import 'package:flutter_application_1/features/attendance/presentation/viewmodels/take_attendance_viewmodel.dart';


final locator = GetIt.instance;

Future<void> init() async {
  // ====================================================================
  // FEATURES
  // ====================================================================
  
  // -------------------- Attendance --------------------
  locator.registerFactory(() => AttendanceViewModel(getCurrentTimeUseCase: locator()));
  locator.registerLazySingleton(() => GetCurrentTimeUseCase(locator()));
  locator.registerLazySingleton<TimeRepository>(() => TimeRepositoryImpl());
  // --- AÑADIR REGISTRO PARA TAKE_ATTENDANCE_VIEWMODEL ---
  // Depende de GetAlumnosUseCase, que ya está registrado más abajo.
  locator.registerFactory(() => TakeAttendanceViewModel(getAlumnosUseCase: locator()));

  // -------------------- Authentication --------------------
  locator.registerFactory(() => AuthViewModel(
    loginUseCase: locator(),
    getCurrentUserUseCase: locator(),
    logoutUseCase: locator(),
  ));
  locator.registerLazySingleton(() => LoginUseCase(locator()));
  locator.registerLazySingleton(() => GetCurrentUserUseCase(locator()));
  locator.registerLazySingleton(() => LogoutUseCase(locator()));
  locator.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(dataSource: locator()));
  locator.registerLazySingleton<AuthDataSource>(() => AuthApiDataSourceImpl(client: locator(), sharedPreferences: locator()));

  // -------------------- Home --------------------
  locator.registerFactory(() => HomeViewModel(getGruposUseCase: locator()));
  locator.registerLazySingleton(() => GetGruposUseCase(locator()));
  locator.registerLazySingleton<HomeRepository>(() => HomeRepositoryImpl(dataSource: locator()));
  locator.registerLazySingleton<HomeDataSource>(() => HomeApiDataSourceImpl(client: locator()));
  
  // -------------------- Student List --------------------
  // Este ViewModel ahora se usa en dos lugares, pero como es 'factory', se crea una nueva instancia cada vez.
  locator.registerFactory(() => StudentListViewModel(getAlumnosUseCase: locator()));
  locator.registerLazySingleton(() => GetAlumnosUseCase(locator()));
  locator.registerLazySingleton<StudentRepository>(() => StudentRepositoryImpl(dataSource: locator()));
  locator.registerLazySingleton<StudentDataSource>(() => StudentApiDataSourceImpl(client: locator()));
  
  // ====================================================================
  // CORE & EXTERNAL
  // ====================================================================
  final sharedPreferences = await SharedPreferences.getInstance();
  locator.registerLazySingleton(() => sharedPreferences);
  locator.registerLazySingleton(() => http.Client());
}