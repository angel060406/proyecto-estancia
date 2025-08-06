import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/widgets/empty_state_widget.dart';
import '../../../authentication/presentation/viewmodels/auth_viewmodel.dart';
import '../viewmodels/home_viewmodel.dart';
import '../widgets/grupo_card.dart';
import '../widgets/grupo_card_shimmer.dart';

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthViewModel>().currentUser;
    final viewModel = context.watch<HomeViewModel>();

    Widget buildContent() {
      switch (viewModel.status) {
        case HomeStatus.loading:
        case HomeStatus.initial:
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: 5,
            itemBuilder: (context, index) => const GrupoCardShimmer(),
          );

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
              icon: Icons.school_outlined,
              title: 'Sin Grupos Asignados',
              message: 'Parece que no tienes cursos para este periodo. Si crees que es un error, contacta a soporte.',
            );
          }
          return AnimationLimiter(
            child: RefreshIndicator(
              onRefresh: () => viewModel.fetchGrupos(),
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                itemCount: viewModel.grupos.length,
                itemBuilder: (context, index) {
                  final grupo = viewModel.grupos[index];
                  return AnimationConfiguration.staggeredList(
                    position: index,
                    duration: const Duration(milliseconds: 375),
                    child: SlideAnimation(
                      verticalOffset: 50.0,
                      child: FadeInAnimation(
                        child: GrupoCard(
                          grupo: grupo,
                          onTap: () {
                            Navigator.of(context).pushNamed(
                              Routes.alumnos,
                              arguments: grupo,
                            );
                          },
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          );
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Bienvenido,',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.grey.shade600),
              ),
              Text(
                user?.nombreCompleto ?? 'Docente',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            'Tus Cursos Asignados',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(child: buildContent()),
      ],
    );
  }
}