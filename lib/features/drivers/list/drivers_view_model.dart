import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/drivers/driver.dart';
import '../../../data/providers.dart';

/// Exposes the current drivers to [DriversScreen] and refreshes them on demand.
class DriversViewModel extends AsyncNotifier<List<Driver>> {
  @override
  Future<List<Driver>> build() {
    final repository = ref.watch(f1RepositoryProvider);
    return repository.getCurrentDrivers();
  }

  /// Command invoked by the view's pull-to-refresh gesture.
  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }
}

final driversViewModelProvider = AsyncNotifierProvider<DriversViewModel, List<Driver>>(
  DriversViewModel.new,
);
