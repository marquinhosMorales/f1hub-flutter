import 'package:intl/intl.dart';

import '../drivers/driver.dart';
import '../teams/team.dart';
import 'circuit.dart';
import 'race_fast_lap.dart';
import 'race_schedule.dart';

class Race {
  static final DateFormat _monthFormatter = DateFormat('MMM');

  final String raceId;
  final String? championshipId;
  final String raceName;
  final int? laps;
  final int round;
  final String? url;
  final RaceSchedule schedule;
  final Circuit circuit;
  final RaceFastLap? fastLap;
  final Driver? winner;
  final Team? teamWinner;

  Race({
    required this.raceId,
    this.championshipId,
    required this.raceName,
    this.laps,
    required this.round,
    this.url,
    required this.schedule,
    required this.circuit,
    this.fastLap,
    this.winner,
    this.teamWinner,
  });

  factory Race.fromJson(Map<String, dynamic> json) {
    return Race(
      raceId: json['raceId'] as String? ?? '',
      championshipId: json['championshipId'] as String?,
      raceName: json['raceName'] as String? ?? '',
      laps: json['laps'] as int?,
      round: json['round'] as int? ?? 0,
      url: json['url'] as String?,
      schedule: RaceSchedule.fromJson(
        json['schedule'] as Map<String, dynamic>? ?? const {},
      ),
      circuit: Circuit.fromJson(
        json['circuit'] as Map<String, dynamic>? ?? const {},
      ),
      fastLap: RaceFastLap.fromJson(json['fast_lap'] as Map<String, dynamic>?),
      winner: json['winner'] != null
          ? Driver.fromJson(json['winner'] as Map<String, dynamic>)
          : null,
      teamWinner: json['teamWinner'] != null
          ? Team.fromJson(json['teamWinner'] as Map<String, dynamic>)
          : null,
    );
  }

  DateTime? get _raceDate => schedule.race.dateTime;

  bool get isUpcoming {
    return isUpcomingOn(DateTime.now());
  }

  bool isUpcomingOn(DateTime referenceDate) {
    final raceDate = _raceDate;
    if (raceDate == null) return false;
    final today = _dateOnly(referenceDate);
    return !_dateOnly(raceDate).isBefore(today);
  }

  bool get isPast => !isUpcoming;

  static DateTime _dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  /// Day range label, e.g. "06-08" spanning from the first practice day to race day.
  String get daysLabel {
    final startDate = schedule.fp1.dateTime ?? _raceDate;
    final endDate = _raceDate;
    if (startDate == null && endDate == null) return '';
    if (startDate == null) return _twoDigitDay(endDate!.day);
    if (endDate == null) return _twoDigitDay(startDate.day);
    if (startDate.day == endDate.day && startDate.month == endDate.month) {
      return _twoDigitDay(endDate.day);
    }
    return '${_twoDigitDay(startDate.day)}-${_twoDigitDay(endDate.day)}';
  }

  static String _twoDigitDay(int day) => day.toString().padLeft(2, '0');

  /// Month label, e.g. "MAR".
  String get monthLabel {
    final raceDate = _raceDate;
    if (raceDate == null) return '';
    return _monthFormatter.format(raceDate).toUpperCase();
  }
}
