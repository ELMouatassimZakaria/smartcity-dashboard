import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config.dart';
import '../models/alert.dart';
import '../models/camera.dart';
import '../models/stats.dart';

class Api {
  final String token;
  Api(this.token);

  Map<String, String> get _headers => {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      };

  /// Connexion : renvoie le token JWT.
  static Future<String> login(String username, String password) async {
    final res = await http.post(
      Uri.parse('${AppConfig.baseUrl}/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': username, 'password': password}),
    );
    if (res.statusCode != 200) {
      throw Exception('Échec de connexion (${res.statusCode})');
    }
    return jsonDecode(res.body)['access_token'] as String;
  }

  Future<List<AlertModel>> getAlerts({String? type, String? severity}) async {
    final params = <String, String>{};
    if (type != null) params['type'] = type;
    if (severity != null) params['severity'] = severity;

    final uri = Uri.parse('${AppConfig.baseUrl}/alerts')
        .replace(queryParameters: params.isEmpty ? null : params);
    final res = await http.get(uri, headers: _headers);
    if (res.statusCode != 200) {
      throw Exception('Erreur ${res.statusCode}');
    }
    final List data = jsonDecode(res.body) as List;
    return data
        .map((e) => AlertModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<StatsModel> getStats() async {
    final res = await http.get(
      Uri.parse('${AppConfig.baseUrl}/stats'),
      headers: _headers,
    );
    if (res.statusCode != 200) {
      throw Exception('Erreur ${res.statusCode}');
    }
    return StatsModel.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
  }

  Future<List<CameraModel>> getCameras() async {
    final res = await http.get(
      Uri.parse('${AppConfig.baseUrl}/cameras'),
      headers: _headers,
    );
    if (res.statusCode != 200) {
      throw Exception('Erreur ${res.statusCode}');
    }
    final List data = jsonDecode(res.body) as List;
    return data
        .map((e) => CameraModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
