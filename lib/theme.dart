import 'package:flutter/material.dart';

const Color seedColor = Color(0xFF3B5BDB);

ThemeData buildTheme() {
  final scheme = ColorScheme.fromSeed(seedColor: seedColor);
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: const Color(0xFFF4F6FB),
    appBarTheme: const AppBarTheme(centerTitle: false),
  );
}

/// Décoration commune des "cartes" de l'interface.
BoxDecoration panelDecoration() => BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
      ],
    );

Color severityColor(String s) {
  switch (s) {
    case 'high':
      return const Color(0xFFE03131);
    case 'medium':
      return const Color(0xFFF08C00);
    default:
      return const Color(0xFF2F9E44);
  }
}

String severityLabel(String s) {
  switch (s) {
    case 'high':
      return 'Élevée';
    case 'medium':
      return 'Moyenne';
    default:
      return 'Faible';
  }
}

Color typeColor(String t) {
  switch (t) {
    case 'congestion':
      return const Color(0xFFF08C00);
    case 'intrusion':
      return const Color(0xFFE03131);
    case 'attroupement':
      return const Color(0xFF3B5BDB);
    default:
      return Colors.grey;
  }
}

IconData typeIcon(String t) {
  switch (t) {
    case 'congestion':
      return Icons.traffic;
    case 'intrusion':
      return Icons.warning_amber_rounded;
    case 'attroupement':
      return Icons.groups;
    default:
      return Icons.notifications;
  }
}

String typeLabel(String t) {
  switch (t) {
    case 'congestion':
      return 'Congestion';
    case 'intrusion':
      return 'Intrusion';
    case 'attroupement':
      return 'Attroupement';
    default:
      return t;
  }
}
