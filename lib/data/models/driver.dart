import 'team.dart';

class Driver {
  final String? driverId;
  final String name;
  final String surname;
  final String? nationality;
  final String? birthday;
  final int? number;
  final String? shortName;
  final String? url;
  final TeamId? teamId;

  Driver({
    this.driverId,
    required this.name,
    required this.surname,
    this.nationality,
    this.birthday,
    this.number,
    this.shortName,
    this.url,
    this.teamId,
  });

  factory Driver.fromJson(Map<String, dynamic> json) {
    return Driver(
      driverId: json['driverId'] as String?,
      name: json['name'] as String? ?? '',
      surname: json['surname'] as String? ?? '',
      nationality: (json['nationality'] ?? json['country']) as String?,
      birthday: json['birthday'] as String?,
      number: json['number'] as int?,
      shortName: json['shortName'] as String?,
      url: json['url'] as String?,
      teamId: json['teamId'] != null ? TeamId.fromRaw(json['teamId'] as String) : null,
    );
  }

  String get driverName => '$name $surname';

  int? get age {
    final parsedBirthday = _parseBirthday(birthday);
    if (parsedBirthday == null) return null;
    final today = DateTime.now();
    var years = today.year - parsedBirthday.year;
    if (today.month < parsedBirthday.month ||
        (today.month == parsedBirthday.month && today.day < parsedBirthday.day)) {
      years--;
    }
    return years;
  }

  static DateTime? _parseBirthday(String? value) {
    if (value == null || value.isEmpty) return null;
    // Format: yyyy-MM-dd
    final isoMatch = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$').firstMatch(value);
    if (isoMatch != null) {
      return DateTime(
        int.parse(isoMatch.group(1)!),
        int.parse(isoMatch.group(2)!),
        int.parse(isoMatch.group(3)!),
      );
    }
    // Format: dd/MM/yyyy
    final slashMatch = RegExp(r'^(\d{2})/(\d{2})/(\d{4})$').firstMatch(value);
    if (slashMatch != null) {
      return DateTime(
        int.parse(slashMatch.group(3)!),
        int.parse(slashMatch.group(2)!),
        int.parse(slashMatch.group(1)!),
      );
    }
    return null;
  }
}
