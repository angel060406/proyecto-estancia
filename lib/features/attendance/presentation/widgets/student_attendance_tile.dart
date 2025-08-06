import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/theme/app_theme.dart';
import 'package:flutter_application_1/features/student_list/domain/entities/alumno.dart';

class StudentAttendanceTile extends StatelessWidget {
  final Alumno alumno;
  final String selectedStatus;
  final ValueChanged<String> onStatusChanged;

  const StudentAttendanceTile({
    super.key,
    required this.alumno,
    required this.selectedStatus,
    required this.onStatusChanged,
  });

  static const List<String> _statuses = ['Presente', 'Retardo', 'Falta', 'Permiso'];
  static const List<Widget> _icons = [
    Tooltip(message: 'Presente', child: Icon(Icons.check_circle_outline, size: 20)),
    Tooltip(message: 'Retardo', child: Icon(Icons.hourglass_bottom_outlined, size: 20)),
    Tooltip(message: 'Falta', child: Icon(Icons.cancel_outlined, size: 20)),
    Tooltip(message: 'Permiso', child: Icon(Icons.request_quote_outlined, size: 20)),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(
            backgroundColor: AppTheme.primaryColor.withAlpha(50),
            foregroundColor: AppTheme.primaryColor,
            child: Text(
              _getInitials(alumno.nombreCompleto),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  alumno.nombreCompleto,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimaryColor,
                  ),
                  softWrap: true, 
                ),
                const SizedBox(height: 2),
                Text(
                  'Matrícula: ${alumno.matricula}',
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppTheme.textSecondaryColor,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          ToggleButtons(
            isSelected: _statuses.map((status) => status == selectedStatus).toList(),
            onPressed: (index) {
              onStatusChanged(_statuses[index]);
            },
            borderRadius: BorderRadius.circular(8),
            selectedColor: Colors.white,
            // --- CORRECCIÓN AQUÍ: Se usa .withAlpha() ---
            color: _getChipColor(selectedStatus).withAlpha(204),
            fillColor: _getChipColor(selectedStatus),
            selectedBorderColor: _getChipColor(selectedStatus),
            borderColor: Colors.grey.shade300,
            constraints: const BoxConstraints(minHeight: 38, minWidth: 38),
            children: _icons,
          ),
        ],
      ),
    );
  }

  String _getInitials(String name) {
    if (name.trim().isEmpty) return '?';
    List<String> nameParts = name.split(' ').where((part) => part.isNotEmpty).toList();
    if (nameParts.isEmpty) return '?';
    String initials = nameParts.first[0];
    if (nameParts.length > 1) {
      initials += nameParts.last[0];
    }
    return initials.toUpperCase();
  }

  Color _getChipColor(String status) {
    switch (status) {
      case 'Presente':
      case 'Permiso':
        return AppTheme.successColor;
      case 'Retardo':
        return Colors.amber.shade700;
      case 'Falta':
        return AppTheme.errorColor;
      default:
        return Colors.grey;
    }
  }
}