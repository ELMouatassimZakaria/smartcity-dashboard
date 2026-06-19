class CameraModel {
  final int id;
  final String name;
  final String location;
  final double latitude;
  final double longitude;
  final bool restricted;

  CameraModel({
    required this.id,
    required this.name,
    required this.location,
    required this.latitude,
    required this.longitude,
    required this.restricted,
  });

  factory CameraModel.fromJson(Map<String, dynamic> j) => CameraModel(
        id: j['id'] as int,
        name: j['name'] as String,
        location: (j['location'] ?? '') as String,
        latitude: (j['latitude'] as num).toDouble(),
        longitude: (j['longitude'] as num).toDouble(),
        restricted: (j['restricted'] ?? false) as bool,
      );
}
