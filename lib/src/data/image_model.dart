import '../domain/image_entity.dart';

class ImageModel extends ImageEntity {
  ImageModel({required super.url});

  factory ImageModel.fromJson(Map<String, dynamic> json) {
    return ImageModel(
      url: json['url'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {'url': url};
  }
}
