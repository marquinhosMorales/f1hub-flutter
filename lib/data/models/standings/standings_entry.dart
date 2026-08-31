import '../drivers/driver.dart';
import '../teams/team.dart';

class StandingsEntry {
  final int classificationId;
  final String? driverId;
  final TeamId? teamId;
  final int points;
  final int position;
  final int? wins;
  final Driver? driver;
  final Team team;

  StandingsEntry({
    required this.classificationId,
    this.driverId,
    this.teamId,
    required this.points,
    required this.position,
    this.wins,
    this.driver,
    required this.team,
  });

  factory StandingsEntry.fromJson(Map<String, dynamic> json) {
    return StandingsEntry(
      classificationId: json['classificationId'] as int? ?? 0,
      driverId: json['driverId'] as String?,
      teamId: json['teamId'] != null ? TeamId.fromRaw(json['teamId'] as String) : null,
      points: json['points'] as int? ?? 0,
      position: json['position'] as int? ?? 0,
      wins: json['wins'] as int?,
      driver: json['driver'] != null ? Driver.fromJson(json['driver'] as Map<String, dynamic>) : null,
      team: Team.fromJson(json['team'] as Map<String, dynamic>? ?? const {}),
    );
  }

  bool get isLeader => position == 1;
}
