import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../data/models/teams/team.dart';

/// Colored banner (team accent) with the team logo and name, mirroring the
/// Android app's TeamDetailHeader.
class TeamDetailHeader extends StatelessWidget {
  final Team team;
  final String? imageUrl;

  const TeamDetailHeader({super.key, required this.team, this.imageUrl});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    // Williams and Audi's brand colors are too vivid at full strength, so the
    // Android app mutes them to 50% opacity; other teams stay solid.
    final teamId = team.teamId;
    final baseColor = teamId?.color ?? Colors.grey;
    final teamColor = (teamId == TeamId.williams || teamId == TeamId.audi)
        ? baseColor.withValues(alpha: 0.5)
        : baseColor;
    final url = imageUrl;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          height: 200,
          color: teamColor,
          child: url == null || url.isEmpty
              ? _TeamNamePlaceholder(name: team.teamName)
              : Padding(
                  padding: const EdgeInsets.all(32),
                  child: Image.network(
                    url,
                    fit: BoxFit.contain,
                    loadingBuilder: (context, child, progress) {
                      if (progress == null) return child;
                      return const Center(
                        child: CircularProgressIndicator(color: Colors.white54),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) =>
                        _TeamNamePlaceholder(name: team.teamName),
                  ),
                ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Text(
            team.teamName,
            textAlign: TextAlign.center,
            style: textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}

class _TeamNamePlaceholder extends StatelessWidget {
  final String name;

  const _TeamNamePlaceholder({required this.name});

  @override
  Widget build(BuildContext context) {
    final initials = name
        .split(' ')
        .where((w) => w.isNotEmpty)
        .map((w) => w[0].toUpperCase())
        .join();
    return Center(
      child: Text(
        initials,
        style: const TextStyle(
          fontFamily: formula1DisplayWideFont,
          fontWeight: FontWeight.w900,
          fontSize: 96,
          color: Colors.white24,
        ),
      ),
    );
  }
}
