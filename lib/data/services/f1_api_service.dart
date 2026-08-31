import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/drivers/current_drivers_response.dart';
import '../models/standings/current_drivers_standings_response.dart';
import '../models/races/current_races_response.dart';
import '../models/standings/current_teams_standings_response.dart';
import '../models/drivers/driver.dart';
import '../models/drivers/driver_detail_response.dart';
import '../models/races/race.dart';
import '../models/standings/standings_entry.dart';
import '../models/teams/team.dart';
import '../models/teams/team_detail_response.dart';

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

  Future<Driver?> fetchDriverDetail(String driverId) async {
    final json = await _getJson('$_baseUrl/drivers/$driverId');
    final drivers = DriverDetailResponse.fromJson(json).drivers;
    return drivers.isEmpty ? null : drivers.first;
  }

  Future<Team?> fetchTeamDetail(String teamId) async {
    final json = await _getJson('$_baseUrl/teams/$teamId');
    final teams = TeamDetailResponse.fromJson(json).teams;
    return teams.isEmpty ? null : teams.first;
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
