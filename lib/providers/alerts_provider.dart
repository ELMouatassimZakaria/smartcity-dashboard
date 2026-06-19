import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import '../config.dart';
import '../models/alert.dart';
import '../services/api.dart';

class AlertsProvider extends ChangeNotifier {
  final List<AlertModel> alerts = [];
  bool loading = false;
  bool connected = false;

  WebSocketChannel? _channel;

  /// Charge l'historique des alertes depuis l'API.
  Future<void> load(String token) async {
    loading = true;
    notifyListeners();
    try {
      final data = await Api(token).getAlerts();
      alerts
        ..clear()
        ..addAll(data);
    } catch (_) {
      // on garde la liste actuelle en cas d'erreur réseau
    }
    loading = false;
    notifyListeners();
  }

  /// Ouvre la connexion temps réel : chaque nouvelle alerte arrive en direct.
  void connectRealtime() {
    if (_channel != null) return;
    try {
      _channel = WebSocketChannel.connect(Uri.parse(AppConfig.wsUrl));
      connected = true;
      notifyListeners();
      _channel!.stream.listen(
        (message) {
          try {
            final data = jsonDecode(message as String) as Map<String, dynamic>;
            alerts.insert(0, AlertModel.fromJson(data));
            notifyListeners();
          } catch (_) {}
        },
        onError: (_) {
          connected = false;
          notifyListeners();
        },
        onDone: () {
          connected = false;
          notifyListeners();
        },
      );
    } catch (_) {
      connected = false;
      _channel = null;
    }
  }

  void disconnect() {
    _channel?.sink.close();
    _channel = null;
    connected = false;
  }

  @override
  void dispose() {
    disconnect();
    super.dispose();
  }
}
