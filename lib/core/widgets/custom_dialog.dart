import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

Future<void> showCustomDialog({
  required BuildContext context,
  required String title,
  required String content,
  String confirmText = 'Aceptar',
  String cancelText = 'Cancelar',
  VoidCallback? onConfirm,
  bool isDestructive = false,
}) {
  return showDialog<void>(
    context: context,
    barrierDismissible: true,
    builder: (BuildContext dialogContext) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        backgroundColor: AppTheme.cardBackgroundColor,
        elevation: 5,
        title: Row(
          children: [
            Icon(
              isDestructive ? Icons.warning_amber_rounded : Icons.help_outline_rounded,
              color: isDestructive ? AppTheme.errorColor : AppTheme.accentColor,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimaryColor,
                ),
              ),
            ),
          ],
        ),
        content: Text(
          content,
          style: const TextStyle(
            color: AppTheme.textSecondaryColor,
            height: 1.5,
          ),
        ),
        actions: <Widget>[
          TextButton(
            child: Text(
              cancelText,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: AppTheme.textSecondaryColor,
              ),
            ),
            onPressed: () {
              Navigator.of(dialogContext).pop();
            },
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: isDestructive ? AppTheme.errorColor : AppTheme.accentColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              elevation: 0,
            ),
            child: Text(confirmText),
            onPressed: () {
              Navigator.of(dialogContext).pop();
              if (onConfirm != null) {
                onConfirm();
              }
            },
          ),
        ],
        actionsPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      );
    },
  );
}