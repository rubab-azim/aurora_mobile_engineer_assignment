import 'package:flutter/material.dart';

class ErrorDisplay extends StatelessWidget {
  final String message;
  final Color backgroundColor;
  final VoidCallback? onRetry;

  const ErrorDisplay({
    super.key,
    required this.message,
    required this.backgroundColor,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final luminance = backgroundColor.computeLuminance();
    final Color textColor = luminance > 0.5 ? Colors.black : Colors.white;
    final Color iconColor = textColor.withOpacity(0.8);

    return Container(
      width: double.infinity,
      height: double.infinity,
      color: backgroundColor,
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline,
              size: 72,
              color: iconColor,
            ),
            const SizedBox(height: 16),
            Text(
              "Oops!",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: TextStyle(
                fontSize: 16,
                color: textColor,
              ),
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: onRetry,
                style: ElevatedButton.styleFrom(
                  backgroundColor: textColor,
                  foregroundColor: backgroundColor,
                ),
                child: const Text('Retry'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
