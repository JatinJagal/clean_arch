import 'package:dio/dio.dart';
import 'package:either_dart/either.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:shoppy_app/core/utils/interceptors.dart';
import 'package:talker_dio_logger/talker_dio_logger_interceptor.dart';
import 'package:talker_dio_logger/talker_dio_logger_settings.dart';

class NetworkService {
  final Dio _dio = Dio();

  //
  /// BaseUrl getter
  String get serverUrl => dotenv.env['SERVER_URL']!;

  // ignore: non_constant_identifier_names
  NetworkService() {
    _dio.options.baseUrl = serverUrl;
    _dio.options.headers = {
      "accept": "application/json",
      "Content-Type": "application/json"
    }; //new contenttype
    _dio.interceptors.addAll([
      /// It is used to catch error while requesting to server.
      ErrorInterceptor(),

      /// It is used to add an authenticate while request an api.
      AuthInterceptor(),

      /// It is used to send information related to user(OS Version, App version) etc.
      UserAgentInterceptor(),
    ]);
    if (kDebugMode) {
      _dio.interceptors.add(
        TalkerDioLogger(
          settings: const TalkerDioLoggerSettings(
            printRequestHeaders: true,
            printResponseHeaders: true,
            printResponseMessage: true,
            printResponseData: true,
            printRequestData: true,
          ),
          // settings: const TalkerDioLoggerSettings(),
        ),
      );
    }
  }

  Future<Either<String, Response>> get(
    //Response<dynamic>?
    String path, {
    Map<String, String>? headers,
    CancelToken? cancelToken,
    Options? options,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final res = await _dio.get(
        path,
        queryParameters: queryParameters,
        cancelToken: cancelToken,
        options: options,
      );
      // print(res.data);
      return Right(res);
    } on DioException catch (e) {
      return Left(e.error.toString());
    }
  }

  Future<Either<String, Response>> post(
    String path,
    dynamic data, {
    CancelToken? cancelToken,
    Options? options,
  }) async {
    try {
      // print(_dio.options.baseUrl);
      // final token = await LocalStorageService.i.getStorageValue("token");
      // print("ufbisbufr-> $token");

      // _dio.options.headers[HttpHeaders.authorizationHeader] = 'Bearer $token';
      final res = await _dio.post(path,
          data: data, cancelToken: cancelToken, options: options);
      // print("Data of user");
      // print(res.statusCode);
      if (res.statusCode == 401) {
        return const Left("Unauthenticated");
      }
      return Right(res);
    } on DioException catch (e) {
      return Left(e.error.toString());
    }
  }

  Future<Either<String, Response>> put(
    //Response<dynamic>?
    String path,
    dynamic data, {
    Map<String, String>? headers,
    CancelToken? cancelToken,
    Options? options,
  }) async {
    try {
      final res = await _dio.put(
        path,
        data: data,
        cancelToken: cancelToken,
        options: options,
      );
      return Right(res);
    } on DioException catch (e) {
      print("This is error $e");
      if (kDebugMode) {
        print(e);
      }
      return Left(e.message.toString());
    }
  }

  Future<Response<dynamic>?> delete(
    String path, {
    Map<String, String>? headers,
    CancelToken? cancelToken,
    Options? options,
  }) async {
    try {
      return _dio.delete(
        path,
        cancelToken: cancelToken,
        options: options,
      );
    } on DioException catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return null;
    }
  }
}
