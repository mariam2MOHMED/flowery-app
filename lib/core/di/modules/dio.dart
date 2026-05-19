import 'package:dio/dio.dart';
import 'package:flowerecommeric/core/di/di.dart';
import 'package:flowerecommeric/core/interceptor/token_interecptor.dart';
import 'package:injectable/injectable.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../constants/end_point_constants.dart';

@module
abstract class DioModule {

  @lazySingleton
  Dio provideDio(
      TokenInterecptor tokenInterecptor,
      PrettyDioLogger logger,
      ) {

    final dio = Dio();

    dio.options.headers = {
      'Content-Type': 'application/json',
    };

    dio.options.baseUrl = Env.apiUrl;

    dio.interceptors.add(tokenInterecptor);
    dio.interceptors.add(logger);

    return dio;
  }

  @lazySingleton
  PrettyDioLogger providePrettyDio() {
    return PrettyDioLogger(
      responseHeader: true,
      requestHeader: true,
      responseBody: true,
      request: true,
      requestBody: true,
    );
  }
}