import 'package:equatable/equatable.dart';

abstract class AppException extends Equatable implements Exception {
  const AppException({required this.message, this.statusCode});

  final String message;
  final int? statusCode;

  @override
  List<Object?> get props => [message, statusCode];
}

class APIException extends AppException {
  const APIException({required super.message, super.statusCode});
}


class CacheException extends AppException {
  const CacheException({required super.message, super.statusCode});
}

class NetworkException extends AppException {
  const NetworkException({required super.message});
}



class BadRequestException extends APIException {
  const BadRequestException({required super.message}) : super(statusCode: 400);
}

class UnauthorizedException extends APIException {
  const UnauthorizedException({required super.message})
      : super(statusCode: 401);
}

class ForbiddenException extends APIException {
  const ForbiddenException({required super.message}) : super(statusCode: 403);
}

class NotFoundException extends APIException {
  const NotFoundException({required super.message}) : super(statusCode: 404);
}

class ServerException extends APIException {
  const ServerException({required super.message, super.statusCode});
}
