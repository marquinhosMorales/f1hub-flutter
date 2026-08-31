import 'driver.dart';

class CurrentDriversResponse {
  final int season;
  final String? championshipId;
  final List<Driver> drivers;

  CurrentDriversResponse({
    required this.season,
    this.championshipId,
    required this.drivers,
  });

  factory CurrentDriversResponse.fromJson(Map<String, dynamic> json) {
    final driversJson = json['drivers'] as List<dynamic>? ?? const [];
    return CurrentDriversResponse(
      season: json['season'] as int? ?? 0,
      championshipId: json['championshipId'] as String?,
      drivers: driversJson.map((e) => Driver.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }
}
