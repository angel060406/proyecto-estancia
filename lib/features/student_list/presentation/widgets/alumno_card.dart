import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/alumno.dart';
import '../../../../core/theme/app_theme.dart';
import '../viewmodels/student_list_viewmodel.dart';

class AlumnoCard extends StatelessWidget {
  final Alumno alumno;
  final int index;

  const AlumnoCard({
    super.key,
    required this.alumno,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<StudentListViewModel>();
    final status = context.watch<StudentListViewModel>().asistencias[alumno.matricula] ?? AttendanceStatus.sinMarcar;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      elevation: 2,
      shadowColor: Colors.black.withAlpha(25), // 0.1 de opacidad
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Información del Alumno ---
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppTheme.primaryColor.withAlpha(204), // 0.8 de opacidad
                  child: Text(
                    (index + 1).toString(),
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(alumno.nombreCompleto, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                      Text('Matrícula: ${alumno.matricula}', style: TextStyle(color: Colors.grey.shade700, fontSize: 13)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // --- Botones de Asistencia ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildAsistenciaButton(
                  context: context,
                  label: 'Presente',
                  icon: Icons.check_circle,
                  status: AttendanceStatus.presente,
                  currentStatus: status,
                  onPressed: () => viewModel.marcarAsistencia(alumno.matricula, AttendanceStatus.presente),
                ),
                _buildAsistenciaButton(
                  context: context,
                  label: 'Retardo',
                  icon: Icons.watch_later,
                  status: AttendanceStatus.retardo,
                  currentStatus: status,
                  onPressed: () => viewModel.marcarAsistencia(alumno.matricula, AttendanceStatus.retardo),
                ),
                _buildAsistenciaButton(
                  context: context,
                  label: 'Falta',
                  icon: Icons.cancel,
                  status: AttendanceStatus.falta,
                  currentStatus: status,
                  onPressed: () => viewModel.marcarAsistencia(alumno.matricula, AttendanceStatus.falta),
                ),
                // --- AÑADIDO: Botón de Permiso ---
                /*_buildAsistenciaButton(
                  context: context,
                  label: 'Permiso',
                  icon: Icons.assignment_ind, // Icono para permiso
                  status: AttendanceStatus.permiso,
                  currentStatus: status,
                  onPressed: () => viewModel.marcarAsistencia(alumno.matricula, AttendanceStatus.permiso),
                ),*/
              ],
            ),
          ],
        ),
      ),
    );
  }

  // --- Widget auxiliar para crear los botones ---
  Widget _buildAsistenciaButton({
    required BuildContext context,
    required String label,
    required IconData icon,
    required AttendanceStatus status,
    required AttendanceStatus currentStatus,
    required VoidCallback onPressed,
  }) {
    final bool isSelected = status == currentStatus;
    Color color;

    switch (status) {
      case AttendanceStatus.presente:
      //case AttendanceStatus.permiso: // Permiso también usa el color de éxito
        color = AppTheme.successColor;
        break;
      case AttendanceStatus.retardo:
        color = AppTheme.warningColor;
        break;
      case AttendanceStatus.falta:
        color = AppTheme.errorColor;
        break;
      default:
        color = Colors.grey;
    }

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4.0),
        child: OutlinedButton.icon(
          onPressed: onPressed,
          icon: Icon(icon, size: 16),
          label: Text(label),
          style: OutlinedButton.styleFrom(
            foregroundColor: isSelected ? Colors.white : color,
            backgroundColor: isSelected ? color : Colors.transparent,
            side: BorderSide(color: color.withAlpha(128)), // 0.5 de opacidad
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            padding: const EdgeInsets.symmetric(vertical: 8),
          ),
        ),
      ),
    );
  }
}