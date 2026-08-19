import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/current_drivers_response.dart';
import '../models/current_drivers_standings_response.dart';
import '../models/current_races_response.dart';
import '../models/current_teams_standings_response.dart';
import '../models/driver.dart';
import '../models/race.dart';
import '../models/standings_entry.dart';

class F1ApiException implements Exception {
  final String message;

  F1ApiException(this.message);

  @override
  String toString() => 'F1ApiException: $message';
}

class F1ApiService {
  static const String _baseUrl = 'https://f1api.dev/api';

  final http.Client _client;

  F1ApiService({http.Client? client}) : _client = client ?? http.Client();

  Future<List<Driver>> fetchCurrentDrivers() async {
    final json = await _getJson('$_baseUrl/current/drivers');
    return CurrentDriversResponse.fromJson(json).drivers;
  }

  Future<List<Race>> fetchCurrentRaces() async {
    final json = await _getJson('$_baseUrl/current');
    return CurrentRacesResponse.fromJson(json).races;
  }

  Future<List<StandingsEntry>> fetchCurrentDriversStandings() async {
    final json = await _getJson('$_baseUrl/current/drivers-championship');
    return CurrentDriversStandingsResponse.fromJson(json).driversChampionship;
  }

  Future<List<StandingsEntry>> fetchCurrentTeamsStandings() async {
    final json = await _getJson('$_baseUrl/current/constructors-championship');
    return CurrentTeamsStandingsResponse.fromJson(json).constructorsChampionship;
  }

  Future<Map<String, dynamic>> _getJson(String url) async {
    late final http.Response response;
    try {
      response = await _client.get(Uri.parse(url));
    } catch (e) {
      throw F1ApiException('Failed to reach $url: $e');
    }
    if (response.statusCode != 200) {
      throw F1ApiException('Request to $url failed with status ${response.statusCode}');
    }
    try {
      return jsonDecode(response.body) as Map<String, dynamic>;
    } catch (e) {
      throw F1ApiException('Failed to parse response from $url: $e');
    }
  }
}
