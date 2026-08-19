class RaceSession {
  final String? date;
  final String? time;
  final DateTime? _dateTime;

  RaceSession({this.date, this.time})
    : _dateTime = date == null ? null : DateTime.tryParse(date);

  factory RaceSession.fromJson(Map<String, dynamic>? json) {
    if (json == null) return RaceSession();
    return RaceSession(
      date: json['date'] as String?,
      time: json['time'] as String?,
    );
  }

  DateTime? get dateTime {
    return _dateTime;
  }
}
