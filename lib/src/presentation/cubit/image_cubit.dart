import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:palette_generator/palette_generator.dart';

import '../../domain/image_entity.dart';
import '../../domain/image_repository.dart';

part 'image_state.dart';

class ImageViewCubit extends Cubit<ImageViewState> {
  ImageViewCubit({required this.repository})
    : super(const ImageViewState(isLoading: true));
  final ImageRepository repository;

  Future<void> fetchRandomImage() async {
    emit(state.copyWith(isLoading: true, hasError: false));

    try {
      final result = await repository.fetchRandomImage();

      result.fold(
        (failure) => emit(
          state.copyWith(
            isLoading: false,
            hasError: true,
            errorMessage: "Failed to load image. Tap retry.",
          ),
        ),
        (image) async {
          try {
            // Compute palette for background
            final palette = await PaletteGenerator.fromImageProvider(
              NetworkImage(image.url),
              size: const Size(200, 200),
              maximumColorCount: 5,
            );

            final dominantColor =
                palette.dominantColor?.color ?? state.backgroundColor;

            emit(
              state.copyWith(
                image: image,
                isLoading: false,
                hasError: false,
                backgroundColor: dominantColor,
              ),
            );
          } catch (e) {
            // Handle palette loading error gracefully
            emit(
              state.copyWith(
                isLoading: false,
                hasError: true,
                errorMessage: "Failed to load image or its colors. Tap retry.",
              ),
            );
            return;
          }
        },
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          hasError: true,
          errorMessage: "Failed to load image. Tap retry.",
        ),
      );
    }
  }
}
