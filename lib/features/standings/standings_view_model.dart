import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/standings/standings_entry.dart';
import '../../data/providers.dart';

/// Exposes the current drivers' championship standings to [StandingsScreen].
class DriversStandingsViewModel extends AsyncNotifier<List<StandingsEntry>> {
  @override
  Future<List<StandingsEntry>> build() {
    final repository = ref.watch(f1RepositoryProvider);
    return repository.getCurrentDriversStandings();
  }

  /// Command invoked by the view's pull-to-refresh gesture.
  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }
}

/// Exposes the current constructors' championship standings to [StandingsScreen].
class TeamsStandingsViewModel extends AsyncNotifier<List<StandingsEntry>> {
  @override
  Future<List<StandingsEntry>> build() {
    final repository = ref.watch(f1RepositoryProvider);
    return repository.getCurrentTeamsStandings();
  }

  /// Command invoked by the view's pull-to-refresh gesture.
  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }
}

final driversStandingsViewModelProvider =
    AsyncNotifierProvider<DriversStandingsViewModel, List<StandingsEntry>>(
      DriversStandingsViewModel.new,
    );

final teamsStandingsViewModelProvider =
    AsyncNotifierProvider<TeamsStandingsViewModel, List<StandingsEntry>>(
      TeamsStandingsViewModel.new,
    );
