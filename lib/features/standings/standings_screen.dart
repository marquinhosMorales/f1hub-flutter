import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/ui/async_state_message.dart';
import '../../data/models/teams/team.dart';
import '../drivers/driver_detail/driver_detail_screen.dart';
import '../teams/team_detail_screen.dart';
import 'standings_view_model.dart';
import 'widgets/standings_list_item.dart';

class StandingsScreen extends ConsumerWidget {
  const StandingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Standings'),
          bottom: const TabBar(
            indicator: UnderlineTabIndicator(
              borderSide: BorderSide(width: 4.0, color: Colors.white),
            ),
            tabs: [
              Tab(text: 'Drivers'),
              Tab(text: 'Teams'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _DriversStandingsTab(),
            _TeamsStandingsTab(),
          ],
        ),
      ),
    );
  }
}

class _DriversStandingsTab extends ConsumerStatefulWidget {
  const _DriversStandingsTab();

  @override
  ConsumerState<_DriversStandingsTab> createState() =>
      _DriversStandingsTabState();
}

class _DriversStandingsTabState extends ConsumerState<_DriversStandingsTab>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final standingsAsync = ref.watch(driversStandingsViewModelProvider);
    return RefreshIndicator(
      onRefresh: () =>
          ref.read(driversStandingsViewModelProvider.notifier).refresh(),
      child: standingsAsync.when(
        data: (entries) {
          if (entries.isEmpty) {
            return const AsyncStateMessage(message: 'No standings found.');
          }
          return ListView.separated(
            physics: const AlwaysScrollableScrollPhysics(),
            itemCount: entries.length,
            separatorBuilder: (_, _) => const Divider(height: 1),
            itemBuilder: (_, index) {
              final entry = entries[index];
              return RepaintBoundary(
                child: StandingsListItem(
                  entry: entry,
                  isDriverStandings: true,
                  onTap: entry.driverId == null
                      ? null
                      : () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => DriverDetailScreen(
                                driverId: entry.driverId!,
                                wikiUrl: entry.driver?.url,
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
          message: 'Failed to load standings.\n$error',
          isError: true,
        ),
      ),
    );
  }
}

class _TeamsStandingsTab extends ConsumerStatefulWidget {
  const _TeamsStandingsTab();

  @override
  ConsumerState<_TeamsStandingsTab> createState() => _TeamsStandingsTabState();
}

class _TeamsStandingsTabState extends ConsumerState<_TeamsStandingsTab>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final standingsAsync = ref.watch(teamsStandingsViewModelProvider);
    return RefreshIndicator(
      onRefresh: () =>
          ref.read(teamsStandingsViewModelProvider.notifier).refresh(),
      child: standingsAsync.when(
        data: (entries) {
          if (entries.isEmpty) {
            return const AsyncStateMessage(message: 'No standings found.');
          }
          return ListView.separated(
            physics: const AlwaysScrollableScrollPhysics(),
            itemCount: entries.length,
            separatorBuilder: (_, _) => const Divider(height: 1),
            itemBuilder: (_, index) {
              final entry = entries[index];
              final teamId = entry.teamId ?? entry.team.teamId;
              return RepaintBoundary(
                child: StandingsListItem(
                  entry: entry,
                  isDriverStandings: false,
                  onTap: teamId == null
                      ? null
                      : () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => TeamDetailScreen(
                                teamId: teamId.apiId,
                                wikiUrl: entry.team.url,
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
          message: 'Failed to load standings.\n$error',
          isError: true,
        ),
      ),
    );
  }
}
