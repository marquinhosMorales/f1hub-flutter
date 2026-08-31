import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/drivers/driver.dart';
import '../../../data/models/wikipedia_summary.dart';
import '../../../data/providers.dart';

/// Uniquely identifies a driver detail request; used as the family param.
typedef DriverDetailArgs = ({String driverId, String? wikiUrl});

class DriverDetailData {
  final Driver driver;
  final WikipediaSummary? wiki;

  DriverDetailData({required this.driver, this.wiki});
}

/// Fetches a single driver's details plus its Wikipedia summary.
class DriverDetailViewModel extends AsyncNotifier<DriverDetailData> {
  DriverDetailViewModel(this.args);

  final DriverDetailArgs args;

  @override
  Future<DriverDetailData> build() async {
    final f1Repository = ref.watch(f1RepositoryProvider);
    final wikipediaRepository = ref.watch(wikipediaRepositoryProvider);

    final results = await Future.wait([
      f1Repository.getDriverDetail(args.driverId),
      wikipediaRepository.getSummary(args.wikiUrl),
    ]);

    final driver = results[0] as Driver?;
    if (driver == null) {
      throw StateError('Driver not found');
    }
    return DriverDetailData(driver: driver, wiki: results[1] as WikipediaSummary?);
  }
}

final driverDetailViewModelProvider = AsyncNotifierProvider.autoDispose
    .family<DriverDetailViewModel, DriverDetailData, DriverDetailArgs>(
  (args) => DriverDetailViewModel(args),
);
