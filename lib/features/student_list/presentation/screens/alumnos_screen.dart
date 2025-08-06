import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../home/domain/entities/grupo.dart';
import '../viewmodels/student_list_viewmodel.dart';
import '../widgets/alumno_card.dart';

class AlumnosScreen extends StatefulWidget {
  final Grupo grupo;

  const AlumnosScreen({super.key, required this.grupo});

  @override
  State<AlumnosScreen> createState() => _AlumnosScreenState();
}

class _AlumnosScreenState extends State<AlumnosScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<StudentListViewModel>().fetchAlumnos(widget.grupo.grupoID);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.grupo.nombreMateria, style: const TextStyle(fontSize: 18)),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(20.0),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Text(
              'Grupo: ${widget.grupo.claveMateria}',
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ),
        ),
      ),
      body: Consumer<StudentListViewModel>(
        builder: (context, viewModel, child) {
          switch (viewModel.status) {
            case StudentListStatus.loading:
              return const Center(child: CircularProgressIndicator());
            case StudentListStatus.error:
              return Center(child: Text('Error: ${viewModel.errorMessage}'));
            case StudentListStatus.loaded:
              if (viewModel.alumnos.isEmpty) {
                return const Center(child: Text('No se encontraron alumnos en este grupo.'));
              }
              return ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: viewModel.alumnos.length,
                itemBuilder: (context, index) {
                  final alumno = viewModel.alumnos[index];
                  // --- CORRECCIÓN APLICADA AQUÍ ---
                  // Se pasa el parámetro 'index' requerido.
                  return AlumnoCard(alumno: alumno, index: index);
                },
              );
            case StudentListStatus.initial:
             return const SizedBox.shrink();
          }
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final viewModel = context.read<StudentListViewModel>();
          final success = await viewModel.guardarAsistencias();
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(success ? 'Asistencias guardadas exitosamente.' : 'Error al guardar.'),
                backgroundColor: success ? Colors.green : Colors.red,
              ),
            );
            if(success) Navigator.of(context).pop();
          }
        },
        label: const Text('Guardar Asistencia'),
        icon: const Icon(Icons.save),
      ),
    );
  }
}