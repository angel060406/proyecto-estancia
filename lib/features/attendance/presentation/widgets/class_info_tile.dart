import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/theme/app_theme.dart';

class ClassInfoTile extends StatelessWidget {
  final String timeRange;
  final String subject;
  final String group;
  final bool isInProgress;
  final VoidCallback? onTap;

  const ClassInfoTile({
    super.key,
    required this.timeRange,
    required this.subject,
    required this.group,
    this.isInProgress = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Colores para el estado "en curso"
    final Color highlightColor = AppTheme.successColor.withAlpha(25); // Un verde muy suave
    final Color accentColor = AppTheme.successColor;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        decoration: BoxDecoration(
          // Fondo blanco o resaltado suave
          color: isInProgress ? highlightColor : Colors.white,
          borderRadius: BorderRadius.circular(12),
          // Borde que cambia de color y grosor si está en curso
          border: Border.all(
            color: isInProgress ? accentColor.withAlpha(150) : Colors.grey.shade200,
            width: isInProgress ? 1.5 : 1,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // --- NUEVO INDICADOR DE ESTADO "EN CURSO" ---
            // Un círculo de color en lugar de una barra.
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: isInProgress ? accentColor : Colors.transparent,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 12),
            // Contenido principal
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    subject,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: AppTheme.textPrimaryColor,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      // Usamos un RichText para combinar texto normal y en negrita
                      RichText(
                        text: TextSpan(
                          style: DefaultTextStyle.of(context).style.copyWith(
                            color: AppTheme.textSecondaryColor,
                            fontSize: 13,
                          ),
                          children: <TextSpan>[
                            const TextSpan(text: 'Grupo: '),
                            TextSpan(text: group, style: const TextStyle(fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                      const Text('  •  '), // Separador
                      Text(
                        timeRange,
                        style: const TextStyle(
                          color: AppTheme.textSecondaryColor,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Icono de flecha para indicar que es clickeable
            const Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}