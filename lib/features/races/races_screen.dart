import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/ui/async_state_message.dart';
import '../../data/models/race.dart';
import 'races_view_model.dart';
import 'widgets/race_list_item.dart';

class RacesScreen extends ConsumerWidget {
  const RacesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final racesByStatusAsync = ref.watch(racesViewModelProvider);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Races'),
          bottom: const TabBar(
            indicator: UnderlineTabIndicator(
              borderSide: BorderSide(width: 4.0, color: Colors.white),
            ),
            tabs: [
              Tab(text: 'Upcoming'),
              Tab(text: 'Past'),
            ],
          ),
        ),
        body: racesByStatusAsync.when(
          data: (racesByStatus) {
            return TabBarView(
              children: [
                _RaceList(
                  races: racesByStatus.upcoming,
                  emptyMessage: 'No upcoming races.',
                ),
                _RaceList(
                  races: racesByStatus.past,
                  emptyMessage: 'No past races.',
                ),
              ],
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => AsyncStateMessage(
            message: 'Failed to load races.\n$error',
            isError: true,
          ),
        ),
      ),
    );
  }
}

class _RaceList extends ConsumerStatefulWidget {
  final List<Race> races;
  final String emptyMessage;

  const _RaceList({required this.races, required this.emptyMessage});

  @override
  ConsumerState<_RaceList> createState() => _RaceListState();
}

class _RaceListState extends ConsumerState<_RaceList>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final races = widget.races;
    final emptyMessage = widget.emptyMessage;
    return RefreshIndicator(
      onRefresh: () => ref.read(racesViewModelProvider.notifier).refresh(),
      child: races.isEmpty
          ? AsyncStateMessage(message: emptyMessage)
          : ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: races.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) => RepaintBoundary(
                child: RaceListItem(race: races[index]),
              ),
            ),
    );
  }
}
