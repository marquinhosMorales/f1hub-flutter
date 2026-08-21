import 'race_session.dart';

class RaceSchedule {
  final RaceSession race;
  final RaceSession? qualy;
  final RaceSession fp1;
  final RaceSession? fp2;
  final RaceSession? fp3;
  final RaceSession? sprintQualy;
  final RaceSession? sprintRace;

  RaceSchedule({
    required this.race,
    this.qualy,
    required this.fp1,
    this.fp2,
    this.fp3,
    this.sprintQualy,
    this.sprintRace,
  });

  factory RaceSchedule.fromJson(Map<String, dynamic> json) {
    return RaceSchedule(
      race: RaceSession.fromJson(json['race'] as Map<String, dynamic>?),
      qualy: RaceSession.fromJson(json['qualy'] as Map<String, dynamic>?),
      fp1: RaceSession.fromJson(json['fp1'] as Map<String, dynamic>?),
      fp2: RaceSession.fromJson(json['fp2'] as Map<String, dynamic>?),
      fp3: RaceSession.fromJson(json['fp3'] as Map<String, dynamic>?),
      sprintQualy: RaceSession.fromJson(json['sprintQualy'] as Map<String, dynamic>?),
      sprintRace: RaceSession.fromJson(json['sprintRace'] as Map<String, dynamic>?),
    );
  }
}
