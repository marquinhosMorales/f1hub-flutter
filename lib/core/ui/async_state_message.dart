import 'package:flutter/material.dart';

/// A scrollable message used for empty/error states so that
/// [RefreshIndicator] still works even when there's no list to scroll.
class AsyncStateMessage extends StatelessWidget {
  final String message;
  final bool isError;

  const AsyncStateMessage({super.key, required this.message, this.isError = false});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  message,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: isError ? Theme.of(context).colorScheme.error : null,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
