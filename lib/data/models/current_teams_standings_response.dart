import 'standings_entry.dart';

class CurrentTeamsStandingsResponse {
  final int season;
  final String? championshipId;
  final List<StandingsEntry> constructorsChampionship;

  CurrentTeamsStandingsResponse({
    required this.season,
    this.championshipId,
    required this.constructorsChampionship,
  });

  factory CurrentTeamsStandingsResponse.fromJson(Map<String, dynamic> json) {
    final entriesJson = json['constructors_championship'] as List<dynamic>? ?? const [];
    return CurrentTeamsStandingsResponse(
      season: json['season'] as int? ?? 0,
      championshipId: json['championshipId'] as String?,
      constructorsChampionship: entriesJson.map((e) => StandingsEntry.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }
}
