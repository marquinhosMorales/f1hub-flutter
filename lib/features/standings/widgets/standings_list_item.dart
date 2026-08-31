import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../data/models/standings/standings_entry.dart';
import '../../../data/models/teams/team.dart';

class StandingsListItem extends StatelessWidget {
  final StandingsEntry entry;

  /// Whether this is a drivers standings entry (shows driver name + team
  /// name) or a teams standings entry (shows only the team name).
  final bool isDriverStandings;
  final VoidCallback? onTap;

  const StandingsListItem({
    super.key,
    required this.entry,
    required this.isDriverStandings,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final colorScheme = theme.colorScheme;
    final teamId = entry.teamId;
    final displayTeamId = teamId ?? entry.team.teamId ?? TeamId.unknown;
    final displayTeamName = displayTeamId.displayName;
    final title = isDriverStandings && entry.driver != null
        ? entry.driver!.driverName
        : displayTeamName;
    final subtitle = isDriverStandings ? displayTeamName : null;

    return InkWell(
      onTap: onTap,
      child: Container(
      color: entry.isLeader
          ? colorScheme.primaryContainer.withValues(alpha: 0.25)
          : null,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          SizedBox(
            width: 40,
            child: Align(
              alignment: Alignment.center,
              child: Text(
                '${entry.position}',
                textAlign: TextAlign.center,
                style: textTheme.titleMedium?.copyWith(
                  fontFamily: formula1DisplayFont,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: entry.isLeader ? const Color(0xFFC9A227) : null,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 4,
            height: 36,
            decoration: BoxDecoration(
              color: teamId?.color ?? Colors.grey,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleMedium,
                ),
                if (subtitle != null)
                  Text(
                    subtitle,
                    style: textTheme.labelLarge?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '${entry.points} pts',
            style: textTheme.bodySmall?.copyWith(fontSize: 12),
          ),
        ],
        ),
      ),
    );
  }
}
