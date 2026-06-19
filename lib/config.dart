class AppConfig {
  /// Adresse du backend FastAPI.
  ///
  /// Selon où tu lances l'app Flutter :
  ///  - Chrome (web) / app macOS / simulateur iOS  -> http://localhost:8000
  ///  - Émulateur Android                          -> http://10.0.2.2:8000
  ///  - Téléphone physique (même Wi-Fi)            -> http://<IP_DU_PC>:8000
  static const String baseUrl = 'http://localhost:8000';

  /// URL du WebSocket temps réel (déduite de baseUrl).
  static String get wsUrl =>
      '${baseUrl.replaceFirst('http', 'ws')}/ws/alerts';
}
