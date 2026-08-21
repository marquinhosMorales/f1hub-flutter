import 'standings_entry.dart';

class CurrentDriversStandingsResponse {
  final int season;
  final String? championshipId;
  final List<StandingsEntry> driversChampionship;

  CurrentDriversStandingsResponse({
    required this.season,
    this.championshipId,
    required this.driversChampionship,
  });

  factory CurrentDriversStandingsResponse.fromJson(Map<String, dynamic> json) {
    final entriesJson = json['drivers_championship'] as List<dynamic>? ?? const [];
    return CurrentDriversStandingsResponse(
      season: json['season'] as int? ?? 0,
      championshipId: json['championshipId'] as String?,
      driversChampionship: entriesJson.map((e) => StandingsEntry.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }
}
