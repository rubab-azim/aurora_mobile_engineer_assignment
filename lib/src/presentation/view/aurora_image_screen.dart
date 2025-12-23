import 'package:aurora_image_app/src/presentation/view/skeleton_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/image_cubit.dart';
import 'error_display.dart';
import 'image_content.dart';

class AuroraImageScreen extends StatelessWidget {
  const AuroraImageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<ImageViewCubit, ImageViewState>(
        builder: (context, state) {
          return AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            color: state.backgroundColor,
            width: double.infinity,
            height: double.infinity,
            child: Center(
              child: state.isLoading
                  ? const ImageSkeletonLoader()
                  : state.hasError
                  ? ErrorDisplay(
                message: state.errorMessage ?? "Something went wrong",
                backgroundColor: state.backgroundColor,
                onRetry: () {
                  context.read<ImageViewCubit>().fetchRandomImage();
                },
              )
                  : ImageContent(
                image: state.image!,
                backgroundColor: state.backgroundColor,
                onNext: () {
                  context.read<ImageViewCubit>().fetchRandomImage();
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
