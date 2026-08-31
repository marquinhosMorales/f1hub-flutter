import '../models/drivers/driver.dart';
import '../models/races/race.dart';
import '../models/standings/standings_entry.dart';
import '../models/teams/team.dart';
import '../services/f1_api_service.dart';

/// Source of truth for F1 data, isolating view models from the API service.
abstract class F1Repository {
  Future<List<Driver>> getCurrentDrivers();
  Future<List<Race>> getCurrentRaces();
  Future<List<StandingsEntry>> getCurrentDriversStandings();
  Future<List<StandingsEntry>> getCurrentTeamsStandings();
  Future<Driver?> getDriverDetail(String driverId);
  Future<Team?> getTeamDetail(String teamId);
}

class F1RepositoryImpl implements F1Repository {
  final F1ApiService _apiService;

  F1RepositoryImpl({F1ApiService? apiService}) : _apiService = apiService ?? F1ApiService();

  @override
  Future<List<Driver>> getCurrentDrivers() => _apiService.fetchCurrentDrivers();

  @override
  Future<List<Race>> getCurrentRaces() => _apiService.fetchCurrentRaces();

  @override
  Future<List<StandingsEntry>> getCurrentDriversStandings() =>
      _apiService.fetchCurrentDriversStandings();

  @override
  Future<List<StandingsEntry>> getCurrentTeamsStandings() =>
      _apiService.fetchCurrentTeamsStandings();

  @override
  Future<Driver?> getDriverDetail(String driverId) => _apiService.fetchDriverDetail(driverId);

  @override
  Future<Team?> getTeamDetail(String teamId) => _apiService.fetchTeamDetail(teamId);
}
