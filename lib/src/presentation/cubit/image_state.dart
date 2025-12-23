part of 'image_cubit.dart';

class ImageViewState {
  final ImageEntity? image;
  final bool isLoading;
  final bool hasError;
  final String? errorMessage;
  final Color backgroundColor;

  const ImageViewState({
    this.image,
    this.isLoading = false,
    this.hasError = false,
    this.errorMessage,
    this.backgroundColor = Colors.white,
  });

  ImageViewState copyWith({
    ImageEntity? image,
    bool? isLoading,
    bool? hasError,
    String? errorMessage,
    Color? backgroundColor,
  }) {
    return ImageViewState(
      image: image ?? this.image,
      isLoading: isLoading ?? this.isLoading,
      hasError: hasError ?? this.hasError,
      errorMessage: errorMessage ?? this.errorMessage,
      backgroundColor: backgroundColor ?? this.backgroundColor,
    );
  }
}
