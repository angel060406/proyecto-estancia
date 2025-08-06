import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/grupo.dart';

class HorarioSemanalWidget extends StatefulWidget {
  final List<Grupo> grupos;

  const HorarioSemanalWidget({super.key, required this.grupos});

  @override
  State<HorarioSemanalWidget> createState() => _HorarioSemanalWidgetState();
}

class _HorarioSemanalWidgetState extends State<HorarioSemanalWidget> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<String> _diasDeLaSemana = ['Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes'];

  @override
  void initState() {
    super.initState();
    int initialIndex = DateTime.now().weekday - 1;
    if (initialIndex < 0 || initialIndex > 4) {
      initialIndex = 0;
    }
    
    _tabController = TabController(
      length: _diasDeLaSemana.length, 
      vsync: this,
      initialIndex: initialIndex,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
  
  Map<int, List<Map<String, String>>> _buildScheduleMap() {
    final Map<int, List<Map<String, String>>> schedule = { 1: [], 2: [], 3: [], 4: [], 5: [] };
    for (var grupo in widget.grupos) {
      for (var horario in grupo.horarios) {
        if (schedule.containsKey(horario.dia)) {
          schedule[horario.dia]!.add({
            'materia': grupo.nombreMateria,
            'grupo': grupo.claveMateria,
            'horario': '${horario.horaInicio} - ${horario.horaFin}',
          });
        }
      }
    }
    schedule.forEach((dia, clases) {
      clases.sort((a, b) => a['horario']!.compareTo(b['horario']!));
    });
    return schedule;
  }

  @override
  Widget build(BuildContext context) {
    final scheduleMap = _buildScheduleMap();

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      elevation: 2,
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            color: Colors.grey.shade100,
            child: TabBar(
              controller: _tabController,
              isScrollable: false, 
              labelColor: AppTheme.primaryColor,
              unselectedLabelColor: Colors.grey.shade600,
              indicatorColor: AppTheme.primaryColor,
              indicatorWeight: 3.0,
              tabs: ['LUN', 'MAR', 'MIÉ', 'JUE', 'VIE']
                  .map((dia) => Tab(text: dia))
                  .toList(),
            ),
          ),
          const Divider(height: 1),

          SizedBox(
            height: 200, 
            child: TabBarView(
              controller: _tabController,
              children: _diasDeLaSemana.map((dia) {
                final diaNumero = _diasDeLaSemana.indexOf(dia) + 1;
                final clasesDelDia = scheduleMap[diaNumero] ?? [];
                return _buildDiaContent(clasesDelDia);
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDiaContent(List<Map<String, String>> clases) {
    if (clases.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.event_available_outlined, size: 48, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            Text('Sin clases programadas', style: TextStyle(color: Colors.grey.shade600)),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16.0),
      itemCount: clases.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        final clase = clases[index];
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 3.0),
              child: Icon(Icons.watch_later_outlined, size: 18, color: AppTheme.textSecondaryColor),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    clase['materia']!,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    softWrap: true,
                  ),
                  Text(
                    'Grupo: ${clase['grupo']}',
                    style: const TextStyle(fontSize: 13, color: AppTheme.textSecondaryColor),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    clase['horario']!,
                    style: const TextStyle(
                      color: AppTheme.primaryColor, 
                      fontWeight: FontWeight.w500,
                      fontSize: 13
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}