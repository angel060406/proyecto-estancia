import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/empty_state_widget.dart'; // Asegúrate de que esta ruta es correcta
import '../../../authentication/presentation/viewmodels/auth_viewmodel.dart';
import '../../../home/presentation/viewmodels/home_viewmodel.dart';
import '../viewmodels/attendance_viewmodel.dart';
import '../widgets/todays_classes_widget.dart'; // Asegúrate de que esta ruta es correcta
import '../widgets/welcome_header.dart'; // Asegúrate de que esta ruta es correcta

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Disparamos la carga de la hora actual y los grupos.
      context.read<AttendanceViewModel>().fetchCurrentTime();
      context.read<HomeViewModel>().fetchGrupos();
    });
  }

  // --- MODIFICACIÓN: Eliminamos el botón 'Tomar Asistencia' ---
  void _showTakeAttendanceSheet(Map<String, dynamic> classData) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                classData['subject'], // Nombre de la materia
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'Grupo: ${classData['group']}  •  Horario: ${classData['timeRange']}', // Información adicional
                style: const TextStyle(color: AppTheme.textSecondaryColor),
              ),
              const Divider(height: 32),
              // Aquí podrías añadir más información detallada de la clase si la tienes.
              // O dejarlo así si el objetivo es solo ver un resumen rápido.

              // === ELIMINADO: El ElevatedButton para "Tomar Asistencia" ===
              // Si aún quieres un botón, pero con otra función, lo modificarías aquí.
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final attendanceViewModel = context.watch<AttendanceViewModel>();
    final authViewModel = context.watch<AuthViewModel>();
    final homeViewModel = context.watch<HomeViewModel>();

    return Scaffold(
      body: _buildContent(context, attendanceViewModel, authViewModel, homeViewModel),
    );
  }

  Widget _buildContent(
    BuildContext context, 
    AttendanceViewModel attendanceViewModel, 
    AuthViewModel authViewModel,
    HomeViewModel homeViewModel,
  ) {
    // Manejo de estados de carga y error combinados
    if (attendanceViewModel.status == TimeStatus.loading || homeViewModel.status == HomeStatus.loading) {
      return const Center(child: CircularProgressIndicator());
    }
    
    if (attendanceViewModel.status == TimeStatus.error) {
      return EmptyStateWidget(
        icon: Icons.cloud_off,
        title: 'Error de Conexión',
        message: attendanceViewModel.errorMessage,
        retryText: 'Reintentar',
        onRetry: () => attendanceViewModel.fetchCurrentTime(),
      );
    }
    if (homeViewModel.status == HomeStatus.error) {
       return EmptyStateWidget(
        icon: Icons.error_outline,
        title: 'Error al Cargar Grupos',
        message: homeViewModel.errorMessage,
        retryText: 'Reintentar',
        onRetry: () => homeViewModel.fetchGrupos(),
      );
    }
    
    // Si ambos ViewModels están cargados y listos
    if (attendanceViewModel.status == TimeStatus.loaded && homeViewModel.status == HomeStatus.loaded) {
      if (attendanceViewModel.currentTime == null) {
        return const Center(child: Text('Hora no disponible.'));
      }
      
      final timeFormatted = DateFormat('HH:mm').format(attendanceViewModel.currentTime!);

      return ListView( // Usamos ListView para que sea scrollable si el contenido crece
        children: [
          WelcomeHeader( // Este widget probablemente tiene el mensaje de bienvenida y el nombre del usuario
            currentTime: attendanceViewModel.currentTime!,
            teacherName: authViewModel.currentUser?.nombreCompleto,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  timeFormatted,
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                        fontWeight: FontWeight.w900,
                        fontSize: 60,
                        color: Theme.of(context).primaryColor,
                        letterSpacing: -2,
                      ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Hora Actual (CDMX)",
                   style: TextStyle(
                    color: Colors.grey, // Asegúrate de que AppTheme.textSecondaryColor exista si quieres usarlo
                    fontSize: 16
                  ),
                ),
              ],
            ),
          ),
          // Este widget es el que muestra las clases del día que se pueden tocar
          TodaysClassesWidget(
            allGrupos: homeViewModel.grupos, 
            currentTime: attendanceViewModel.currentTime!,
            onClassTap: (classData) => _showTakeAttendanceSheet(classData),
          ),
          const SizedBox(height: 16),
        ],
      );
    }
    // Caso por defecto si los estados no son ni de carga ni cargados (ej. initial antes del fetch)
    return const Center(child: CircularProgressIndicator());
  }
}