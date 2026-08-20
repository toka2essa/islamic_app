import 'dart:convert';

import 'package:fpdart/fpdart.dart';
import 'package:http/http.dart' as http;

import '../errors/failures.dart';
import 'api_consumer.dart';

class ApiConsumerImpl implements ApiConsumer {
  final http.Client _client;

  ApiConsumerImpl({http.Client? client}) : _client = client ?? http.Client();

  @override
  Future<Either<ServerFailure, Map<String, dynamic>>> get({
    required String path,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) async {
    return _send(
      () => _client.get(
        Uri.parse(path).replace(
          queryParameters: queryParameters?.map(
            (key, value) => MapEntry(key, value.toString()),
          ),
        ),
        headers: headers?.map((key, value) => MapEntry(key, value.toString())),
      ),
    );
  }

  Future<Either<ServerFailure, Map<String, dynamic>>> _send(
    Future<http.Response> Function() request,
  ) async {
    try {
      final response = await request();
      final body = jsonDecode(response.body);
      if (response.statusCode < 200 || response.statusCode >= 300) {
        return Left(ServerFailure('HTTP ${response.statusCode}'));
      }
      if (body is! Map<String, dynamic>) {
        return const Left(ServerFailure('Invalid response format'));
      }
      return Right(body);
    } catch (error) {
      return Left(ServerFailure(error.toString()));
    }
  }

  @override
  Future<Either<ServerFailure, Map<String, dynamic>>> post({
    required String path,
    required Object body,
    String? contentType,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? queryParameters,
  }) => _unsupported('POST');

  @override
  Future<Either<ServerFailure, Map<String, dynamic>>> put({
    required String path,
    required Map<String, dynamic> body,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) => _unsupported('PUT');

  @override
  Future<Either<ServerFailure, Map<String, dynamic>>> delete({
    required String path,
    Map<String, dynamic>? body,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) => _unsupported('DELETE');

  Future<Either<ServerFailure, Map<String, dynamic>>> _unsupported(
    String method,
  ) async {
    return Left(ServerFailure('$method is not implemented'));
  }
}
