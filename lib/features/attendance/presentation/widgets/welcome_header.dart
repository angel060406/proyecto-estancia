import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:auto_size_text/auto_size_text.dart';

class WelcomeHeader extends StatelessWidget {
  final DateTime currentTime;
  final String? teacherName;

  const WelcomeHeader({
    super.key,
    required this.currentTime,
    this.teacherName,
  });

  String _getGreeting(int hour) {
    if (hour >= 5 && hour < 12) {
      return 'Buenos días';
    } else if (hour >= 12 && hour < 20) {
      return 'Buenas tardes';
    } else {
      return 'Buenas noches';
    }
  }

  String _getFirstName(String? fullName) {
    if (fullName == null || fullName.trim().isEmpty) {
      return 'Docente';
    }
    return fullName.trim().split(' ').last;
  }

  static const Map<int, Color> _colorStops = {
    0: Color(0xFF0D47A1),
    5: Color(0xFF1E88E5),
    7: Color(0xFFFF8A65),
    11: Color(0xFF4FC3F7),
    16: Color(0xFFFFA726),
    18: Color(0xFFF57C00),
    20: Color(0xFF3949AB),
    23: Color(0xFF1A237E),
  };

  Color _getBackgroundColor(DateTime time) {
    final hour = time.hour;
    final startHour = _colorStops.keys.lastWhere((h) => h <= hour, orElse: () => _colorStops.keys.last);
    final endHour = _colorStops.keys.firstWhere((h) => h > hour, orElse: () => _colorStops.keys.first);
    final startColor = _colorStops[startHour]!;
    final endColor = _colorStops[endHour]!;
    final totalRange = (endHour - startHour) % 24;
    final currentProgress = (hour - startHour) % 24;
    final t = totalRange == 0 ? 0.0 : currentProgress / totalRange;
    return Color.lerp(startColor, endColor, t)!;
  }

  @override
  Widget build(BuildContext context) {
    final greeting = _getGreeting(currentTime.hour);
    final firstName = _getFirstName(teacherName);
    final dateFormatted = DateFormat.yMMMMEEEEd('es_ES').format(currentTime);
    final backgroundColor = _getBackgroundColor(currentTime);

    return AnimatedContainer(
      duration: const Duration(seconds: 1),
      curve: Curves.easeInOut,
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [backgroundColor, backgroundColor.withAlpha(204)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: backgroundColor.withAlpha(100),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          AutoSizeText(
            '$greeting, $firstName',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 24,
            ),
            maxLines: 1,
            minFontSize: 14,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.calendar_today_outlined, color: Colors.white.withAlpha(229), size: 16),
              const SizedBox(width: 8),
              Text(
                dateFormatted,
                style: TextStyle(
                  color: Colors.white.withAlpha(229),
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}