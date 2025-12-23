import 'package:flutter/material.dart';
import '../../domain/image_entity.dart';
import 'error_display.dart';

class ImageContent extends StatelessWidget {
  final ImageEntity image;
  final Color backgroundColor;
  final VoidCallback onNext;

  const ImageContent({
    super.key,
    required this.image,
    required this.backgroundColor,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: AspectRatio(
            aspectRatio: 1,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                image.url,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return ErrorDisplay(
                    message: "Failed to load image",
                    backgroundColor: backgroundColor,
                    onRetry: onNext,
                  );
                },
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
        ElevatedButton(
          onPressed: onNext,
          child: const Text('Another'),
        ),
      ],
    );
  }
}
