import 'package:flutter/material.dart';

/// A label/value row used in detail screens (e.g. "Nationality: British").
class InfoRow extends StatelessWidget {
  final String label;
  final Widget value;

  const InfoRow({super.key, required this.label, required this.value});

  /// Convenience constructor for plain text values.
  factory InfoRow.text(String label, String value, {Key? key}) {
    return InfoRow(key: key, label: label, value: Text(value));
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: DefaultTextStyle.merge(
              style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              textAlign: TextAlign.end,
              child: value,
            ),
          ),
        ],
      ),
    );
  }
}
