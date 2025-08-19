import 'dart:convert';

// import 'package:http/http.dart' as http;

import 'package:lms/service/apiservice/config.dart';

import 'package:dio/dio.dart';

class ApiService {
  int notificationCount = 0;

  Dio _dio = Dio();

  bool isLive = true;

  Uri _buildUri(String port, String endpoint) {                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       
    print('HOST${AppConfig.HOST}');

    print(Uri.parse(
        '${AppConfig.URL}${AppConfig.HOST}:$port${AppConfig.API_PREFIX}/$endpoint'));

    return Uri.parse(
        '${AppConfig.URL}${AppConfig.HOST}:$port${AppConfig.API_PREFIX}/$endpoint');
  }

  Future<dynamic> get(
      String port, String endpoint, Map<String, dynamic> params) async {
    if (isLive) {
      port = '8000';
    }

    final response = await _dio.get(
      _buildUri(port, endpoint).toString(),
      queryParameters: params,
    );

    if (response.statusCode == 200) {
      return json.decode(response.data);
    } else {
      throw Exception('Failed to perform GET request');
    }
  }


  Future<dynamic> post(
      String port, String endpoint, Map<String, dynamic> body) async {
    try {
      if (isLive) {
        port = '8000';
      }

      final response = await _dio.postUri(
        _buildUri(port, endpoint),

        data: body, // No need to encode data, Dio handles it automatically

        options: Options(contentType: Headers.jsonContentType),
      );

      // print('isLive$isLive');

      print(response);

      if (response.statusCode == 200) {
        return json.decode(response.data); // Response data is already decoded
      } else {
        throw Exception('Failed to perform POST request');
      }
    } catch (error) {
      throw Exception('Failed to perform POST request: $error');
    }
  }

  Future<dynamic> put(String port, String endpoint, dynamic body) async {
    if (isLive) {
      port = '8000';
    }

    final response = await _dio.putUri(
      _buildUri(port, endpoint),
      data: body,
      options: Options(contentType: Headers.jsonContentType),
    );

    if (response.statusCode == 200) {
      return json.decode(response.data);
    } else {
      throw Exception('Failed to perform PUT request');
    }
  }

  Future<dynamic> delete(String port, String endpoint,
      Map<String, dynamic> queryParameters) async {
    try {
      if (isLive) {
        port = '8000';
      }

      final response = await _dio.delete(
        _buildUri(port, endpoint).toString(),
        queryParameters: queryParameters,
      );

      if (response.statusCode == 200) {
        return json.decode(response.data);
      } else {
        throw Exception('Failed to perform DELETE request');
      }
    } catch (error) {
      throw Exception('Failed to perform DELETE request: $error');
    }
  }

// Add more methods as needed, such as PATCH, HEAD, etc.
}
