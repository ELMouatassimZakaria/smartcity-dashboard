class AlertModel {
  final int id;
  final int cameraId;
  final String camera;
  final String type;
  final String severity;
  final int count;
  final DateTime timestamp;
  final String details;
  final String imageUrl;

  AlertModel({
    required this.id,
    required this.cameraId,
    required this.camera,
    required this.type,
    required this.severity,
    required this.count,
    required this.timestamp,
    required this.details,
    required this.imageUrl,
  });

  factory AlertModel.fromJson(Map<String, dynamic> j) => AlertModel(
        id: j['id'] as int,
        cameraId: j['camera_id'] as int,
        camera: (j['camera'] ?? '') as String,
        type: j['type'] as String,
        severity: j['severity'] as String,
        count: (j['count'] ?? 0) as int,
        timestamp: DateTime.parse(j['timestamp'] as String),
        details: (j['details'] ?? '') as String,
        imageUrl: (j['image_url'] ?? '') as String,
      );
}
