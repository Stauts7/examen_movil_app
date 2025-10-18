import 'package:flutter/material.dart';

/// Colores principales de la aplicación (paleta coherente)
class AppColors {
  static const Color primary = Color(0xFF0066CC);
  static const Color accent = Color(0xFF00CC99);
  static const Color background = Color(0xFFF2F2F2);
  static const Color textDark = Color(0xFF333333);
  static const Color textLight = Color(0xFFFFFFFF);
  static const Color error = Color(0xFFE53935);
}

/// Estilos de texto comunes
class AppTextStyles {
  static const TextStyle title = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: AppColors.textDark,
  );

  static const TextStyle subtitle = TextStyle(
    fontSize: 16,
    color: AppColors.textDark,
  );

  static const TextStyle button = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppColors.textLight,
  );
}

/// URLs y configuraciones globales
class AppConfig {
  static const String baseUrl = "http://143.198.118.203:8100";
  static const String username = "test";
  static const String password = "test2023";
}

/// Endpoints de la API
class Endpoints {
  static const String products = 'products';
  static const String categories = 'categories';
  static const String providers = 'providers';
}
