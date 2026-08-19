import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/ui/async_state_message.dart';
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
      onRefresh: () => ref.read(driversStandingsViewModelProvider.notifier).refresh(),
      child: standingsAsync.when(
        data: (entries) {
          if (entries.isEmpty) {
            return const AsyncStateMessage(message: 'No standings found.');
          }
          return ListView.separated(
            physics: const AlwaysScrollableScrollPhysics(),
            itemCount: entries.length,
            separatorBuilder: (context, index) => const Divider(height: 1),
            itemBuilder: (context, index) => RepaintBoundary(
              child: StandingsListItem(
                entry: entries[index],
                isDriverStandings: true,
              ),
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => AsyncStateMessage(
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
      onRefresh: () => ref.read(teamsStandingsViewModelProvider.notifier).refresh(),
      child: standingsAsync.when(
        data: (entries) {
          if (entries.isEmpty) {
            return const AsyncStateMessage(message: 'No standings found.');
          }
          return ListView.separated(
            physics: const AlwaysScrollableScrollPhysics(),
            itemCount: entries.length,
            separatorBuilder: (context, index) => const Divider(height: 1),
            itemBuilder: (context, index) => RepaintBoundary(
              child: StandingsListItem(
                entry: entries[index],
                isDriverStandings: false,
              ),
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => AsyncStateMessage(
          message: 'Failed to load standings.\n$error',
          isError: true,
        ),
      ),
    );
  }
}
