import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/ui/async_state_message.dart';
import '../../../data/models/teams/team.dart';
import 'driver_detail_view_model.dart';
import 'widgets/driver_detail_body.dart';
import 'widgets/driver_detail_image.dart';

class DriverDetailScreen extends ConsumerWidget {
  final String driverId;
  final String? wikiUrl;

  const DriverDetailScreen({super.key, required this.driverId, this.wikiUrl});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final args = (driverId: driverId, wikiUrl: wikiUrl);
    final detailAsync = ref.watch(driverDetailViewModelProvider(args));

    return Scaffold(
      appBar: AppBar(
        actions: [
          if (wikiUrl != null && wikiUrl!.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.info_outline),
              tooltip: 'Open Wikipedia',
              onPressed: () => launchUrl(Uri.parse(wikiUrl!), mode: LaunchMode.externalApplication),
            ),
        ],
      ),
      body: detailAsync.when(
        data: (data) => SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DriverDetailImage(
                driver: data.driver,
                imageUrl: data.wiki?.imageUrl,
                initials: _initialsFor(data.driver.name, data.driver.surname),
                accentColor: data.driver.teamId?.color ?? Theme.of(context).colorScheme.primary,
              ),
              DriverDetailBody(driver: data.driver, biography: data.wiki?.extract),
            ],
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => AsyncStateMessage(
          message: 'Failed to load driver.\n$error',
          isError: true,
        ),
      ),
    );
  }

  String _initialsFor(String name, String surname) {
    final first = name.isNotEmpty ? name[0] : '';
    final last = surname.isNotEmpty ? surname[0] : '';
    return '$first$last'.toUpperCase();
  }
}
