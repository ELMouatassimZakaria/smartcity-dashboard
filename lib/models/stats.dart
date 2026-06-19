class StatsModel {
  final int total24h;
  final Map<String, int> byType;
  final Map<String, int> bySeverity;

  StatsModel({
    required this.total24h,
    required this.byType,
    required this.bySeverity,
  });

  factory StatsModel.fromJson(Map<String, dynamic> j) => StatsModel(
        total24h: (j['total_24h'] ?? 0) as int,
        byType: Map<String, int>.from(j['by_type'] ?? <String, int>{}),
        bySeverity: Map<String, int>.from(j['by_severity'] ?? <String, int>{}),
      );
}
