import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/teams/team.dart';
import '../../data/models/wikipedia_summary.dart';
import '../../data/providers.dart';

/// Uniquely identifies a team detail request; used as the family param.
typedef TeamDetailArgs = ({String teamId, String? wikiUrl});

class TeamDetailData {
  final Team team;
  final WikipediaSummary? wiki;

  TeamDetailData({required this.team, this.wiki});
}

/// Fetches a single team's details plus its Wikipedia summary.
class TeamDetailViewModel extends AsyncNotifier<TeamDetailData> {
  TeamDetailViewModel(this.args);

  final TeamDetailArgs args;

  @override
  Future<TeamDetailData> build() async {
    final f1Repository = ref.watch(f1RepositoryProvider);
    final wikipediaRepository = ref.watch(wikipediaRepositoryProvider);

    final results = await Future.wait([
      f1Repository.getTeamDetail(args.teamId),
      wikipediaRepository.getSummary(args.wikiUrl),
    ]);

    final team = results[0] as Team?;
    if (team == null) {
      throw StateError('Team not found');
    }
    return TeamDetailData(team: team, wiki: results[1] as WikipediaSummary?);
  }
}

final teamDetailViewModelProvider = AsyncNotifierProvider.autoDispose
    .family<TeamDetailViewModel, TeamDetailData, TeamDetailArgs>(
  (args) => TeamDetailViewModel(args),
);
