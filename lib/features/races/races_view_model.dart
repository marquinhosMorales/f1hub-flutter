import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/races/race.dart';
import '../../data/providers.dart';

class RacesByStatus {
  final List<Race> upcoming;
  final List<Race> past;

  const RacesByStatus({required this.upcoming, required this.past});
}

/// Exposes races split into upcoming/past to [RacesScreen] and refreshes them on demand.
class RacesViewModel extends AsyncNotifier<RacesByStatus> {
  @override
  Future<RacesByStatus> build() async {
    final repository = ref.watch(f1RepositoryProvider);
    final races = await repository.getCurrentRaces();
    return _classify(races);
  }

  /// Command invoked by the view's pull-to-refresh gesture.
  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  RacesByStatus _classify(List<Race> races) {
    final today = DateTime.now();
    final upcoming = <Race>[];
    final past = <Race>[];

    for (final race in races) {
      if (race.isUpcomingOn(today)) {
        upcoming.add(race);
      } else {
        past.add(race);
      }
    }

    upcoming.sort((a, b) => a.round.compareTo(b.round));
    past.sort((a, b) => b.round.compareTo(a.round));

    return RacesByStatus(upcoming: upcoming, past: past);
  }
}

final racesViewModelProvider = AsyncNotifierProvider<RacesViewModel, RacesByStatus>(
  RacesViewModel.new,
);
