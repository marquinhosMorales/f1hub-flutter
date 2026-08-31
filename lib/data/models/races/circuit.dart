class Circuit {
  final String circuitId;
  final String circuitName;
  final String? country;
  final String? city;
  final String? circuitLength;
  final String? lapRecord;
  final int? firstParticipationYear;
  final int? corners;
  final String? fastestLapDriverId;
  final String? fastestLapTeamId;
  final int? fastestLapYear;
  final String? url;

  Circuit({
    required this.circuitId,
    required this.circuitName,
    this.country,
    this.city,
    this.circuitLength,
    this.lapRecord,
    this.firstParticipationYear,
    this.corners,
    this.fastestLapDriverId,
    this.fastestLapTeamId,
    this.fastestLapYear,
    this.url,
  });

  factory Circuit.fromJson(Map<String, dynamic> json) {
    return Circuit(
      circuitId: json['circuitId'] as String? ?? '',
      circuitName: json['circuitName'] as String? ?? '',
      country: json['country'] as String?,
      city: json['city'] as String?,
      circuitLength: json['circuitLength'] as String?,
      lapRecord: json['lapRecord'] as String?,
      firstParticipationYear: json['firstParticipationYear'] as int?,
      corners: json['corners'] as int?,
      fastestLapDriverId: json['fastestLapDriverId'] as String?,
      fastestLapTeamId: json['fastestLapTeamId'] as String?,
      fastestLapYear: json['fastestLapYear'] as int?,
      url: json['url'] as String?,
    );
  }
}
