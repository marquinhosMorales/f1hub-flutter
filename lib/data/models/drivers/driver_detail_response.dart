import 'driver.dart';

class DriverDetailResponse {
  final List<Driver> drivers;

  DriverDetailResponse({required this.drivers});

  factory DriverDetailResponse.fromJson(Map<String, dynamic> json) {
    final driversJson = json['driver'] as List<dynamic>? ?? const [];
    return DriverDetailResponse(
      drivers: driversJson.map((e) => Driver.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }
}
