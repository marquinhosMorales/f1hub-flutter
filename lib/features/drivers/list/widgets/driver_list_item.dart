import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/country_flags.dart';
import '../../../../data/models/drivers/driver.dart';
import '../../../../data/models/teams/team.dart';

class DriverListItem extends StatelessWidget {
  final Driver driver;
  final VoidCallback? onTap;

  const DriverListItem({super.key, required this.driver, this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final teamId = driver.teamId ?? TeamId.unknown;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
        children: [
          SizedBox(
            width: 44,
            child: Align(
              alignment: Alignment.center,
              child: Text(
                driver.number != null ? '${driver.number}' : '-',
                textAlign: TextAlign.center,
                style: textTheme.titleMedium?.copyWith(
                  fontFamily: formula1DisplayWideFont,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 4,
            height: 36,
            decoration: BoxDecoration(
              color: teamId.color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      fit: FlexFit.loose,
                      child: Text(
                        driver.driverName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleMedium,
                      ),
                    ),
                    const SizedBox(width: 8),
                    buildFlag(driver.nationality),
                  ],
                ),
                Text(
                  teamId.displayName,
                  style: textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
        ),
      ),
    );
  }
}
