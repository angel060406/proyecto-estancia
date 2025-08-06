import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_1/core/theme/app_theme.dart';
import 'package:flutter_application_1/core/widgets/empty_state_widget.dart';
import 'package:flutter_application_1/features/home/domain/entities/grupo.dart';
import '../viewmodels/take_attendance_viewmodel.dart';
import '../widgets/student_attendance_tile.dart';

class TakeAttendanceScreen extends StatefulWidget {
  final Grupo grupo;
  const TakeAttendanceScreen({super.key, required this.grupo});

  @override
  State<TakeAttendanceScreen> createState() => _TakeAttendanceScreenState();
}

class _TakeAttendanceScreenState extends State<TakeAttendanceScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TakeAttendanceViewModel>().fetchAlumnos(widget.grupo.grupoID);
    });
  }

  void _showSaveConfirmationDialog() {
    // Obtenemos el contexto del Navigator principal para mostrar el diálogo
    // sobre la pantalla de "Asistencia", no sobre la que estamos a punto de cerrar.
    final navigatorContext = Navigator.of(context).context;

    showDialog(
      context: navigatorContext,
      barrierDismissible: true,
      builder: (dialogContext) {
        return const AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(16))),
          title: Row(
            children: [
              Icon(Icons.check_circle, color: AppTheme.successColor),
              SizedBox(width: 12),
              Text('Guardado'),
            ],
          ),
          content: Text('La lista de asistencia se ha guardado correctamente.'),
        );
      },
    );

    Timer(const Duration(seconds: 2), () {
      // Usamos el mismo contexto guardado para cerrar el diálogo.
      Navigator.of(navigatorContext, rootNavigator: true).pop();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          children: [
            Text(widget.grupo.nombreMateria, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600), overflow: TextOverflow.ellipsis),
            Text('Grupo: ${widget.grupo.claveMateria}', style: const TextStyle(fontSize: 14, color: Colors.white70))
          ],
        ),
      ),
      body: Consumer<TakeAttendanceViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.status == TakeAttendanceStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (viewModel.status == TakeAttendanceStatus.error) {
            return EmptyStateWidget(
              icon: Icons.error_outline,
              title: 'Error al Cargar Alumnos',
              message: viewModel.errorMessage,
              retryText: 'Reintentar',
              onRetry: () => viewModel.fetchAlumnos(widget.grupo.grupoID),
            );
          }
          if (viewModel.alumnos.isEmpty) {
            return const EmptyStateWidget(icon: Icons.person_off_outlined, title: 'Sin Alumnos', message: 'No se encontraron alumnos en este grupo.');
          }
          
          return Column(
            children: [
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: viewModel.alumnos.length,
                  separatorBuilder: (context, index) => const Divider(),
                  itemBuilder: (context, index) {
                    final alumno = viewModel.alumnos[index];
                    return StudentAttendanceTile(
                      alumno: alumno,
                      selectedStatus: viewModel.attendanceStatusMap[alumno.matricula] ?? 'Presente',
                      onStatusChanged: (newStatus) => viewModel.updateStudentStatus(alumno.matricula, newStatus),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: viewModel.status == TakeAttendanceStatus.saving 
                      ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                      : const Icon(Icons.save),
                    label: Text(viewModel.status == TakeAttendanceStatus.saving ? 'Guardando...' : 'Guardar Asistencia'),
                    onPressed: viewModel.status == TakeAttendanceStatus.saving 
                      ? null 
                      : () async {
                          // --- CAMBIO CLAVE 2: Secuencia segura ---
                          // 1. Guardamos el futuro de la operación de guardado en una variable.
                          Future<void> saveOperation = viewModel.saveAttendance();

                          // 2. Cerramos la pantalla actual.
                          Navigator.of(context).pop();

                          // 3. Mostramos el diálogo de confirmación inmediatamente.
                          _showSaveConfirmationDialog();
                          
                          // 4. Esperamos a que la operación de guardado termine en segundo plano.
                          // Esto es opcional pero bueno para asegurar que la simulación se complete.
                          await saveOperation;
                        },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}