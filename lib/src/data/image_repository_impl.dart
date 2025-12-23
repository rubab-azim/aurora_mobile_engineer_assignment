import 'package:aurora_image_app/src/data/image_model.dart';
import 'package:aurora_image_app/src/domain/image_repository.dart';
import 'package:dartz/dartz.dart';

import '../../core/errors/exception.dart';
import '../../core/errors/failure.dart';
import '../../core/services/network/api_service.dart';
import '../../core/utils/constants/api_constants.dart';
import '../../core/utils/typedef.dart';
import '../domain/image_entity.dart';

class ImageRepositoryImpl implements ImageRepository {
  const ImageRepositoryImpl({required ApiService apiService})
    : _apiService = apiService;

  final ApiService _apiService;

  @override
  ResultFuture<ImageEntity> fetchRandomImage() async {
    try {
      final response = await _apiService.get(APIConstants.randomImage);
      final imageModel = ImageModel.fromJson(response);
      return Right(ImageEntity(url: imageModel.url));
    } on AppException catch (e) {
      return Left(APIFailure(message: e.message, statusCode: e.statusCode));
    }
  }
}
