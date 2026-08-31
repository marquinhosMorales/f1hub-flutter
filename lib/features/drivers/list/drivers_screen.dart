import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/ui/async_state_message.dart';
import '../driver_detail/driver_detail_screen.dart';
import 'drivers_view_model.dart';
import 'widgets/driver_list_item.dart';

class DriversScreen extends ConsumerWidget {
  const DriversScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final driversAsync = ref.watch(driversViewModelProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Drivers')),
      body: RefreshIndicator(
        onRefresh: () => ref.read(driversViewModelProvider.notifier).refresh(),
        child: driversAsync.when(
          data: (drivers) {
            if (drivers.isEmpty) {
              return const AsyncStateMessage(message: 'No drivers found.');
            }
            return ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: drivers.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (_, index) {
                final driver = drivers[index];
                return RepaintBoundary(
                  child: DriverListItem(
                    driver: driver,
                    onTap: driver.driverId == null
                        ? null
                        : () => Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => DriverDetailScreen(
                                  driverId: driver.driverId!,
                                  wikiUrl: driver.url,
                                ),
                              ),
                            ),
                  ),
                );
              },
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => AsyncStateMessage(
            message: 'Failed to load drivers.\n$error',
            isError: true,
          ),
        ),
      ),
    );
  }
}
