import 'package:flutter/material.dart';

import '../../../core/ui/info_row.dart';
import '../../../core/utils/country_flags.dart';
import '../../../data/models/teams/team.dart';

/// Shows the team's info rows and biography.
class TeamDetailBody extends StatelessWidget {
  final Team team;
  final String? biography;

  const TeamDetailBody({super.key, required this.team, this.biography});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Information', style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          InfoRow(
            label: 'Nationality',
            value: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Flexible(child: Text(team.teamNationality ?? 'N/A', textAlign: TextAlign.end)),
                const SizedBox(width: 6),
                buildFlag(team.teamNationality),
              ],
            ),
          ),
          InfoRow.text('First Appearance', team.firstAppearance ?? 'N/A'),
          InfoRow.text(
            'Constructors Championships',
            '${team.constructorsChampionships ?? 0}',
          ),
          InfoRow.text('Drivers Championships', '${team.driversChampionships ?? 0}'),
          const SizedBox(height: 24),
          Text('Biography', style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(
            biography ?? 'No biography available.',
            style: textTheme.bodyLarge?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
