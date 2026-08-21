import 'race.dart';

class CurrentRacesResponse {
  final int season;
  final List<Race> races;

  CurrentRacesResponse({
    required this.season,
    required this.races,
  });

  factory CurrentRacesResponse.fromJson(Map<String, dynamic> json) {
    final racesJson = json['races'] as List<dynamic>? ?? const [];
    return CurrentRacesResponse(
      season: json['season'] as int? ?? 0,
      races: racesJson.map((e) => Race.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }
}
