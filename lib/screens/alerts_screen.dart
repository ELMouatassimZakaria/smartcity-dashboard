import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../models/alert.dart';
import '../providers/alerts_provider.dart';
import '../providers/auth_provider.dart';
import '../theme.dart';
import 'alert_detail_screen.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AlertsProvider>();
    final auth = context.read<AuthProvider>();

    if (provider.loading && provider.alerts.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.alerts.isEmpty) {
      return RefreshIndicator(
        onRefresh: () => provider.load(auth.token!),
        child: ListView(
          children: [
            const SizedBox(height: 120),
            Icon(Icons.check_circle_outline,
                size: 56, color: Colors.grey[400]),
            const SizedBox(height: 12),
            Center(
              child: Text(
                'Aucune alerte pour le moment.',
                style: TextStyle(color: Colors.grey[600]),
              ),
            ),
            const SizedBox(height: 6),
            Center(
              child: Text(
                'Les nouvelles alertes apparaîtront ici en direct.',
                style: TextStyle(color: Colors.grey[500], fontSize: 13),
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () => provider.load(auth.token!),
      child: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: provider.alerts.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, i) => _AlertCard(alert: provider.alerts[i]),
      ),
    );
  }
}

class _AlertCard extends StatelessWidget {
  final AlertModel alert;
  const _AlertCard({required this.alert});

  @override
  Widget build(BuildContext context) {
    final color = severityColor(alert.severity);
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => AlertDetailScreen(alert: alert)),
      ),
      child: Container(
        decoration: panelDecoration(),
        child: Row(
          children: [
            Container(
              width: 6,
              height: 84,
              decoration: BoxDecoration(
                color: color,
                borderRadius: const BorderRadius.horizontal(
                  left: Radius.circular(16),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: CircleAvatar(
                backgroundColor: typeColor(alert.type).withOpacity(0.15),
                child: Icon(typeIcon(alert.type), color: typeColor(alert.type)),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          typeLabel(alert.type),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: color.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            severityLabel(alert.severity),
                            style: TextStyle(
                              color: color,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      alert.details,
                      style: TextStyle(color: Colors.grey[700], fontSize: 13),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${alert.camera} · ${DateFormat('dd/MM HH:mm:ss').format(alert.timestamp)}',
                      style: TextStyle(color: Colors.grey[500], fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(right: 8),
              child: Icon(Icons.chevron_right, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
