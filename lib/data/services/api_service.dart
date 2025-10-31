import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/utils/app_logger.dart';

/// API Service for handling network requests
/// Example service showing how to structure API calls
class ApiService {
  static const String _baseUrl = 'https://api.example.com';
  static const Duration _timeout = Duration(seconds: 30);

  // Singleton pattern
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  /// GET request
  Future<Map<String, dynamic>> get(
    String endpoint, {
    Map<String, String>? headers,
  }) async {
    try {
      final url = Uri.parse('$_baseUrl$endpoint');
      AppLogger.logApiRequest('GET', url.toString());

      final response = await http
          .get(
            url,
            headers: _getHeaders(headers),
          )
          .timeout(_timeout);

      AppLogger.logApiResponse(response.statusCode, url.toString());
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('GET request failed', error: e);
      rethrow;
    }
  }

  /// POST request
  Future<Map<String, dynamic>> post(
    String endpoint, {
    Map<String, dynamic>? data,
    Map<String, String>? headers,
  }) async {
    try {
      final url = Uri.parse('$_baseUrl$endpoint');
      AppLogger.logApiRequest('POST', url.toString(), data: data);

      final response = await http
          .post(
            url,
            headers: _getHeaders(headers),
            body: json.encode(data),
          )
          .timeout(_timeout);

      AppLogger.logApiResponse(response.statusCode, url.toString());
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('POST request failed', error: e);
      rethrow;
    }
  }

  /// PUT request
  Future<Map<String, dynamic>> put(
    String endpoint, {
    Map<String, dynamic>? data,
    Map<String, String>? headers,
  }) async {
    try {
      final url = Uri.parse('$_baseUrl$endpoint');
      AppLogger.logApiRequest('PUT', url.toString(), data: data);

      final response = await http
          .put(
            url,
            headers: _getHeaders(headers),
            body: json.encode(data),
          )
          .timeout(_timeout);

      AppLogger.logApiResponse(response.statusCode, url.toString());
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('PUT request failed', error: e);
      rethrow;
    }
  }

  /// DELETE request
  Future<Map<String, dynamic>> delete(
    String endpoint, {
    Map<String, String>? headers,
  }) async {
    try {
      final url = Uri.parse('$_baseUrl$endpoint');
      AppLogger.logApiRequest('DELETE', url.toString());

      final response = await http
          .delete(
            url,
            headers: _getHeaders(headers),
          )
          .timeout(_timeout);

      AppLogger.logApiResponse(response.statusCode, url.toString());
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('DELETE request failed', error: e);
      rethrow;
    }
  }

  /// Get default headers
  Map<String, String> _getHeaders(Map<String, String>? customHeaders) {
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    if (customHeaders != null) {
      headers.addAll(customHeaders);
    }

    return headers;
  }

  /// Handle API response
  Map<String, dynamic> _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (response.body.isEmpty) {
        return {'success': true};
      }
      return json.decode(response.body) as Map<String, dynamic>;
    } else {
      throw Exception('API Error: ${response.statusCode} - ${response.body}');
    }
  }
}

