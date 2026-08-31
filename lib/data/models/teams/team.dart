import 'package:flutter/material.dart';

enum TeamId {
  mclaren,
  mercedes,
  redBull,
  ferrari,
  williams,
  haas,
  astonMartin,
  racingBulls,
  alpine,
  audi,
  cadillac,
  unknown;

  static TeamId fromRaw(String? raw) {
    switch (raw) {
      case 'mclaren':
        return TeamId.mclaren;
      case 'mercedes':
        return TeamId.mercedes;
      case 'red_bull':
        return TeamId.redBull;
      case 'ferrari':
        return TeamId.ferrari;
      case 'williams':
        return TeamId.williams;
      case 'haas':
        return TeamId.haas;
      case 'aston_martin':
        return TeamId.astonMartin;
      case 'rb':
        return TeamId.racingBulls;
      case 'alpine':
        return TeamId.alpine;
      case 'audi':
        return TeamId.audi;
      case 'cadillac':
        return TeamId.cadillac;
      default:
        return TeamId.unknown;
    }
  }
}

extension TeamIdDisplay on TeamId {
  /// Raw API slug, the inverse of [TeamId.fromRaw]. Used to build detail URLs.
  String get apiId {
    switch (this) {
      case TeamId.mclaren:
        return 'mclaren';
      case TeamId.mercedes:
        return 'mercedes';
      case TeamId.redBull:
        return 'red_bull';
      case TeamId.ferrari:
        return 'ferrari';
      case TeamId.williams:
        return 'williams';
      case TeamId.haas:
        return 'haas';
      case TeamId.astonMartin:
        return 'aston_martin';
      case TeamId.racingBulls:
        return 'rb';
      case TeamId.alpine:
        return 'alpine';
      case TeamId.audi:
        return 'audi';
      case TeamId.cadillac:
        return 'cadillac';
      case TeamId.unknown:
        return 'unknown';
    }
  }

  String get displayName {
    switch (this) {
      case TeamId.redBull:
        return 'Red Bull Racing';
      case TeamId.astonMartin:
        return 'Aston Martin';
      case TeamId.racingBulls:
        return 'Racing Bulls';
      case TeamId.mclaren:
        return 'McLaren';
      case TeamId.mercedes:
        return 'Mercedes';
      case TeamId.ferrari:
        return 'Ferrari';
      case TeamId.williams:
        return 'Williams';
      case TeamId.haas:
        return 'Haas';
      case TeamId.alpine:
        return 'Alpine';
      case TeamId.audi:
        return 'Audi';
      case TeamId.cadillac:
        return 'Cadillac';
      case TeamId.unknown:
        return 'Unknown';
    }
  }

  Color get color {
    switch (this) {
      case TeamId.mclaren:
        return const Color(0xFFFF8000);
      case TeamId.mercedes:
        return const Color(0xFF27F4D2);
      case TeamId.redBull:
        return const Color(0xFF001739);
      case TeamId.ferrari:
        return const Color(0xFFE8002D);
      case TeamId.williams:
        return const Color(0xFF1868DB);
      case TeamId.haas:
        return const Color(0xFFB6BABD);
      case TeamId.astonMartin:
        return const Color(0xFF229971);
      case TeamId.racingBulls:
        return const Color(0xFF6692FF);
      case TeamId.alpine:
        return const Color(0xFF00A1E8);
      case TeamId.audi:
        return const Color(0xFFFF2D00);
      case TeamId.cadillac:
        return const Color(0xFFAAAAAD);
      case TeamId.unknown:
        return const Color(0xFF9E9E9E);
    }
  }
}

class Team {
  final TeamId? teamId;
  final String teamName;
  final String? country;
  final String? teamNationality;
  final String? firstAppearance;
  final int? constructorsChampionships;
  final int? driversChampionships;
  final String? url;

  Team({
    this.teamId,
    required this.teamName,
    this.country,
    this.teamNationality,
    this.firstAppearance,
    this.constructorsChampionships,
    this.driversChampionships,
    this.url,
  });

  factory Team.fromJson(Map<String, dynamic> json) {
    return Team(
      teamId: json['teamId'] != null ? TeamId.fromRaw(json['teamId'] as String) : null,
      teamName: json['teamName'] as String? ?? '',
      country: json['country'] as String?,
      teamNationality: json['teamNationality'] as String?,
      firstAppearance: (json['firstAppareance'] ?? json['firstAppeareance'] ?? json['firstAppearance'])?.toString(),
      constructorsChampionships: json['constructorsChampionships'] as int?,
      driversChampionships: json['driversChampionships'] as int?,
      url: json['url'] as String?,
    );
  }
}
