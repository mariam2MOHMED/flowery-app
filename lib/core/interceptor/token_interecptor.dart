
import 'package:dio/dio.dart';
import 'package:flowerecommeric/core/local_storage/secure_storage.dart';
import 'package:injectable/injectable.dart';
@lazySingleton
class TokenInterecptor extends Interceptor{
  final SecureStorageService _secureStorageService;
   TokenInterecptor(this._secureStorageService);
  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final token =await _secureStorageService.getToken();
    if(token!=null&& token.isNotEmpty){
      options.headers['Authorization']='Bearer $token';
    }
    return handler.next(options);
  }
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      _secureStorageService.clearAll();
    }
    return handler.next(err);
  }
}