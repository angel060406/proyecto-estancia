import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/widgets/empty_state_widget.dart';
import '../viewmodels/home_viewmodel.dart';
import '../widgets/horario_cuadricula_widget.dart';
import '../widgets/horario_semanal_widget.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeViewModel>(
      builder: (context, viewModel, child) {
        switch (viewModel.status) {
          case HomeStatus.loading:
          case HomeStatus.initial:
            return _buildShimmer(context);

          case HomeStatus.error:
            return EmptyStateWidget(
              icon: Icons.error_outline,
              title: 'Ocurrió un Error',
              message: viewModel.errorMessage,
              retryText: 'Reintentar',
              onRetry: () => viewModel.fetchGrupos(),
            );

          case HomeStatus.loaded:
            if (viewModel.grupos.isEmpty) {
              return const EmptyStateWidget(
                icon: Icons.calendar_today_outlined,
                title: 'Sin Horario Disponible',
                message: 'No hay horarios para mostrar porque no tienes grupos asignados.',
              );
            }
            return RefreshIndicator(
              onRefresh: () => viewModel.fetchGrupos(),
              child: ListView(
                children: [
                  const SizedBox(height: 16),
                  HorarioSemanalWidget(grupos: viewModel.grupos),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                    child: Card(
                      elevation: 1,
                      child: ExpansionTile(
                        title: const Text(
                          'Ver Horario Completo en Cuadrícula',
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                        leading: const Icon(Icons.grid_view_rounded),
                        children: <Widget>[
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: HorarioCuadriculaWidget(grupos: viewModel.grupos),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            );
        }
      },
    );
  }

  Widget _buildShimmer(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: ListView(
        children: [
          const SizedBox(height: 16),
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Container(
              height: 250,
              width: double.infinity,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          // Shimmer para el ExpansionTile
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Container(
              height: 60,
              width: double.infinity,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}