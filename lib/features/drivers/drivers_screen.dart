import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/ui/async_state_message.dart';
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
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) => RepaintBoundary(
                child: DriverListItem(driver: drivers[index]),
              ),
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => AsyncStateMessage(
            message: 'Failed to load drivers.\n$error',
            isError: true,
          ),
        ),
      ),
    );
  }
}
