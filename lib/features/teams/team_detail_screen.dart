import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/ui/async_state_message.dart';
import 'team_detail_view_model.dart';
import 'widgets/team_detail_body.dart';
import 'widgets/team_detail_header.dart';

class TeamDetailScreen extends ConsumerWidget {
  final String teamId;
  final String? wikiUrl;

  const TeamDetailScreen({super.key, required this.teamId, this.wikiUrl});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final args = (teamId: teamId, wikiUrl: wikiUrl);
    final detailAsync = ref.watch(teamDetailViewModelProvider(args));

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
              TeamDetailHeader(team: data.team, imageUrl: data.wiki?.imageUrl),
              TeamDetailBody(team: data.team, biography: data.wiki?.extract),
            ],
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => AsyncStateMessage(
          message: 'Failed to load team.\n$error',
          isError: true,
        ),
      ),
    );
  }
}
