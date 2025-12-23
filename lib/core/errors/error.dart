class DataSourceError {
  DataSourceError._();

  static const String networkError =
      'No internet connection or request timed out. Please check your '
      'connection and try again.';
  static const String requestCancellationError = 'Request was cancelled.';
  static const String unknownError = 'An unexpected error occurred.';
  static const String badRequestError =
      'Invalid request. Please check your input.';
  static const String unauthorizedRequestError =
      'Unauthorized request. Please log in again.';
  static const String notFoundRequestError = 'Requested resource not found.';
  static const String forbiddenRequestError = 'Access denied.';
  static const String internalServerError =
      'Internal server error. Try again later.';
  static const String cacheError = 'Invalid value type, Cache Error';
}
