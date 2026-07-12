class City {
  final String id;
  final String city;
  final double latitude;
  final double longitude;
  final String timezone;

  /// Static (non-DST-aware) UTC offset in hours. Pakistan does not observe
  /// daylight saving time, so this is safe without pulling in the
  /// `timezone`/tzdata package.
  final double utcOffsetHours;

  const City({
    required this.id,
    required this.city,
    required this.latitude,
    required this.longitude,
    required this.timezone,
    required this.utcOffsetHours,
  });

  factory City.fromJson(Map<String, dynamic> json) => City(
        id: json['id'] as String,
        city: json['city'] as String,
        latitude: (json['latitude'] as num).toDouble(),
        longitude: (json['longitude'] as num).toDouble(),
        timezone: json['timezone'] as String,
        utcOffsetHours: (json['utcOffsetHours'] as num).toDouble(),
      );
}
