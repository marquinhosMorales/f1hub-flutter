import 'team.dart';

class TeamDetailResponse {
  final List<Team> teams;

  TeamDetailResponse({required this.teams});

  factory TeamDetailResponse.fromJson(Map<String, dynamic> json) {
    final teamsJson = json['team'] as List<dynamic>? ?? const [];
    return TeamDetailResponse(
      teams: teamsJson.map((e) => Team.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }
}
