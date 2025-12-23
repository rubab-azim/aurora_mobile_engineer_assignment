import 'dart:convert';

import '../../errors/error.dart';
import '../../errors/exception.dart';
import 'package:http/http.dart' as http;

class ApiService {
  final _client = http.Client();
  final String baseUrl;

  ApiService(this.baseUrl);

  Future<Map<String, dynamic>> get(String path) async {
    final response = await _client.get(Uri.parse('$baseUrl$path'));

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body);
    } else {
      throw APIException(
        message: DataSourceError.unknownError,
        statusCode: 500,
      );
    }
  }
}
