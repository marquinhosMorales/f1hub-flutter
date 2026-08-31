import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../data/models/drivers/driver.dart';
import '../../../../data/providers.dart';

/// Shows the driver's image and identity, keeping the face in frame when found.
class DriverDetailImage extends ConsumerWidget {
  final Driver driver;
  final String? imageUrl;
  final String initials;
  final Color accentColor;
  final double height;

  const DriverDetailImage({
    super.key,
    required this.driver,
    required this.imageUrl,
    required this.initials,
    required this.accentColor,
    this.height = 320,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final url = imageUrl;
    final Widget image;
    if (url == null || url.isEmpty) {
      image = _DriverImage(
        initials: initials,
        accentColor: accentColor,
        height: height,
      );
    } else {
      final photoAsync = ref.watch(driverPhotoProvider(url));
      image = photoAsync.when(
        // Photo + alignment resolve together so the image never renders unaligned first.
        data: (photo) => _DriverImage(
          imageBytes: photo?.bytes,
          initials: initials,
          accentColor: accentColor,
          height: height,
          alignment: photo?.alignment ?? Alignment.center,
        ),
        loading: () => SizedBox(
          height: height,
          width: double.infinity,
          child: Container(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            child: const Center(child: CircularProgressIndicator()),
          ),
        ),
        error: (_, _) => _DriverImage(
          imageUrl: url,
          initials: initials,
          accentColor: accentColor,
          height: height,
        ),
      );
    }

    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        image,
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (driver.number != null)
                Text(
                  '${driver.number}',
                  style: textTheme.displaySmall?.copyWith(color: f1Red),
                ),
              const SizedBox(width: 12),
              Text(driver.driverName, style: textTheme.headlineSmall),
            ],
          ),
        ),
      ],
    );
  }
}

class _DriverImage extends StatelessWidget {
  final String? imageUrl;
  final Uint8List? imageBytes;
  final String initials;
  final Color accentColor;
  final double height;
  final Alignment alignment;

  const _DriverImage({
    this.imageUrl,
    this.imageBytes,
    required this.initials,
    required this.accentColor,
    required this.height,
    this.alignment = Alignment.center,
  });

  @override
  Widget build(BuildContext context) {
    final bytes = imageBytes;
    final url = imageUrl;
    final Widget content;
    if (bytes != null) {
      content = Image.memory(
        bytes,
        fit: BoxFit.cover,
        alignment: alignment,
        errorBuilder: (_, _, _) => _InitialsFallback(initials: initials, accentColor: accentColor),
      );
    } else if (url != null && url.isNotEmpty) {
      content = Image.network(
        url,
        fit: BoxFit.cover,
        alignment: alignment,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return const Center(child: CircularProgressIndicator());
        },
        errorBuilder: (_, _, _) => _InitialsFallback(initials: initials, accentColor: accentColor),
      );
    } else {
      content = _InitialsFallback(initials: initials, accentColor: accentColor);
    }

    return SizedBox(
      height: height,
      width: double.infinity,
      child: Container(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        child: content,
      ),
    );
  }
}

class _InitialsFallback extends StatelessWidget {
  final String initials;
  final Color accentColor;

  const _InitialsFallback({required this.initials, required this.accentColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: accentColor.withValues(alpha: 0.15),
      alignment: Alignment.center,
      child: Text(
        initials,
        style: const TextStyle(
          fontFamily: formula1DisplayWideFont,
          fontWeight: FontWeight.w900,
          fontSize: 96,
          color: Colors.black12,
        ),
      ),
    );
  }
}
