import 'package:flutter/material.dart';

import '../../../../core/ui/info_row.dart';
import '../../../../core/utils/country_flags.dart';
import '../../../../data/models/drivers/driver.dart';

/// Shows the driver's info rows and biography.
class DriverDetailBody extends StatelessWidget {
  final Driver driver;
  final String? biography;

  const DriverDetailBody({super.key, required this.driver, this.biography});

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
                Flexible(child: Text(driver.nationality ?? 'N/A', textAlign: TextAlign.end)),
                const SizedBox(width: 6),
                buildFlag(driver.nationality),
              ],
            ),
          ),
          InfoRow.text('Date of Birth', driver.formattedBirthday ?? 'N/A'),
          if (driver.age != null) InfoRow.text('Age', '${driver.age}'),
          if (driver.shortName != null) InfoRow.text('Short Name', driver.shortName!),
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
