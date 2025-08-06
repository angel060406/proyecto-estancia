import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/theme/app_theme.dart';
import 'package:flutter_application_1/features/home/domain/entities/grupo.dart';
import 'class_info_tile.dart';

class TodaysClassesWidget extends StatelessWidget {
  final List<Grupo> allGrupos;
  final DateTime currentTime;
  final Function(Map<String, dynamic>) onClassTap;

  const TodaysClassesWidget({
    super.key,
    required this.allGrupos,
    required this.currentTime,
    required this.onClassTap,
  });

  List<Map<String, dynamic>> _getTodaysClasses() {
    // Simulación para Martes (weekday = 2)
    const int today = 2; 

    final List<Map<String, dynamic>> todaysClasses = [];
    for (var grupo in allGrupos) {
      for (var horario in grupo.horarios) {
        if (horario.dia == today) {
          todaysClasses.add({
            'timeRange': '${horario.horaInicio} - ${horario.horaFin}',
            'subject': grupo.nombreMateria,
            'group': grupo.claveMateria,
            'startTime': horario.horaInicio,
          });
        }
      }
    }
    todaysClasses.sort((a, b) => a['startTime'].compareTo(b['startTime']));
    return todaysClasses;
  }

  @override
  Widget build(BuildContext context) {
    final todaysClasses = _getTodaysClasses();

    // Envolvemos todo en una sola Card para dar la sensación de un "tablón".
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Clases de Hoy (Simulación Martes)',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimaryColor,
              ),
            ),
            const Divider(height: 24, thickness: 1),
            if (todaysClasses.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 24.0),
                  child: Text(
                    'No tienes clases programadas para hoy.',
                    style: TextStyle(color: AppTheme.textSecondaryColor),
                  ),
                ),
              )
            else
              ListView.separated(
                itemCount: todaysClasses.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                // Usamos un divisor sutil entre cada clase.
                separatorBuilder: (context, index) => Divider(
                  height: 20,
                  thickness: 1,
                  color: Colors.grey.shade100,
                ),
                itemBuilder: (context, index) {
                  final classData = todaysClasses[index];
                  
                  // Simulación para resaltar la primera clase
                  final bool isNow = index == 0;

                  return ClassInfoTile(
                    timeRange: classData['timeRange'],
                    subject: classData['subject'],
                    group: classData['group'],
                    isInProgress: isNow,
                    onTap: () => onClassTap(classData),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}