import '../../core/utils/typedef.dart';
import 'image_entity.dart';

//incase if we need dto extend

abstract class ImageRepository {
  ResultFuture<ImageEntity> fetchRandomImage();
}
