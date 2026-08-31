class RaceFastLap {
  final String? fastLap;
  final String? fastLapDriverId;
  final String? fastLapTeamId;

  RaceFastLap({this.fastLap, this.fastLapDriverId, this.fastLapTeamId});

  factory RaceFastLap.fromJson(Map<String, dynamic>? json) {
    if (json == null) return RaceFastLap();
    return RaceFastLap(
      fastLap: json['fast_lap'] as String?,
      fastLapDriverId: json['fast_lap_driver_id'] as String?,
      fastLapTeamId: json['fast_lap_team_id'] as String?,
    );
  }
}
