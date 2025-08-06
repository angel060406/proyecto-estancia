import 'package:flutter/material.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/grupo.dart';
import '../../domain/entities/horario.dart';

class HorarioCuadriculaWidget extends StatelessWidget {
  final List<Grupo> grupos;

  // Constantes de diseño para la cuadrícula
  static const double _hourRowHeight = 60.0;
  static const double _dayHeaderHeight = 30.0;
  static const double _timeColWidth = 50.0;

  const HorarioCuadriculaWidget({super.key, required this.grupos});

  Color _getColorForMateria(String materia) {
    final baseColors = [
      AppTheme.accentColor,
      AppTheme.successColor,
      Colors.orange.shade700,
      Colors.teal.shade400,
      Colors.purple.shade300,
      Colors.brown.shade400
    ];
    final hash = materia.hashCode;
    return baseColors[hash % baseColors.length];
  }

  double _timeStringToDouble(String time) {
    try {
      final parts = time.split(':');
      final hour = int.parse(parts[0]);
      final minute = int.parse(parts[1]);
      return hour + (minute / 60.0);
    } catch (e) {
      return 0.0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final timeSlots = ['07:00', '08:00', '09:00', '10:00', '11:00', '12:00', '13:00', '14:00', '15:00', '16:00', '17:00'];
    final totalHeight = timeSlots.length * _hourRowHeight + _dayHeaderHeight;

    return LayoutBuilder(
      builder: (context, constraints) {
        final double availableWidth = constraints.maxWidth;

        return SizedBox(
          height: totalHeight,
          child: Stack(
            children: [
              _buildGridBackground(context, timeSlots, availableWidth),
              ..._buildClassItems(context, availableWidth),
            ],
          ),
        );
      },
    );
  }

  Widget _buildGridBackground(BuildContext context, List<String> timeSlots, double availableWidth) {
    final dias = ['LUN', 'MAR', 'MIÉ', 'JUE', 'VIE'];
    final dayColWidth = (availableWidth - _timeColWidth) / dias.length;

    return Column(
      children: [
        SizedBox(
          height: _dayHeaderHeight,
          child: Row(
            children: [
              const SizedBox(width: _timeColWidth),
              ...dias.map((dia) => SizedBox(
                width: dayColWidth,
                child: Center(
                  child: Text(dia, style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
              )),
            ],
          ),
        ),
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: _timeColWidth,
                child: Column(
                  children: timeSlots.map((time) => SizedBox(
                    height: _hourRowHeight,
                    child: Center(
                      child: Text(time, style: TextStyle(fontSize: 10, color: Colors.grey.shade700)),
                    ),
                  )).toList(),
                ),
              ),
              Expanded(
                child: Stack(
                  children: [
                    Column(
                      children: timeSlots.map((_) => Container(
                        height: _hourRowHeight,
                        decoration: BoxDecoration(
                          border: Border(top: BorderSide(color: Colors.grey.shade200)),
                        ),
                      )).toList(),
                    ),
                    Row(
                      children: dias.map((_) => Container(
                        width: dayColWidth,
                        decoration: BoxDecoration(
                          border: Border(left: BorderSide(color: Colors.grey.shade200)),
                        ),
                      )).toList(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  List<Widget> _buildClassItems(BuildContext context, double availableWidth) {
    List<Widget> classItems = [];
    final double dayColWidth = (availableWidth - _timeColWidth) / 5;
    const double gridStartHour = 7.0;

    for (var grupo in grupos) {
      for (var horario in grupo.horarios) {
        if (horario.dia < 1 || horario.dia > 5) continue;

        final double startTime = _timeStringToDouble(horario.horaInicio);
        final double endTime = _timeStringToDouble(horario.horaFin);
        final double duration = endTime - startTime;

        if (duration <= 0) continue;

        final double top = (startTime - gridStartHour) * _hourRowHeight + _dayHeaderHeight;
        final double left = _timeColWidth + (horario.dia - 1) * dayColWidth;
        final double height = duration * _hourRowHeight;
        
        final color = _getColorForMateria(grupo.nombreMateria);

        classItems.add(
          Positioned(
            top: top,
            left: left,
            height: height,
            width: dayColWidth,
            child: GestureDetector(
              onTap: () => _showHorarioDetailsBottomSheet(context, grupo, horario, color),
              child: Container(
                margin: const EdgeInsets.all(1.5),
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: color.withAlpha(50),
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: color),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: AutoSizeText(
                        grupo.nombreMateria,
                        style: TextStyle(
                          color: HSLColor.fromColor(color).withLightness(0.2).toColor(),
                          fontWeight: FontWeight.bold,
                        ),
                        minFontSize: 8,
                        wrapWords: true,
                      ),
                    ),
                    Text(
                      grupo.claveMateria,
                       style: TextStyle(
                        color: HSLColor.fromColor(color).withLightness(0.3).toColor(),
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }
    }
    return classItems;
  }
  
  void _showHorarioDetailsBottomSheet(BuildContext context, Grupo grupo, Horario horario, Color color) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          decoration: BoxDecoration(
            border: Border(top: BorderSide(color: color, width: 6)),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  grupo.nombreMateria,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.class_outlined, color: AppTheme.primaryColor),
                  title: const Text('Grupo'),
                  subtitle: Text(grupo.claveMateria, style: Theme.of(context).textTheme.bodyLarge),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.access_time_filled_outlined, color: AppTheme.primaryColor),
                  title: const Text('Horario'),
                  subtitle: Text('${horario.horaInicio} - ${horario.horaFin}', style: Theme.of(context).textTheme.bodyLarge),
                ),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Cerrar'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}