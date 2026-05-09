// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:pretty_dio_logger/pretty_dio_logger.dart' as _i528;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../interceptor/token_interecptor.dart' as _i931;
import '../local_storage/secure_storage.dart' as _i146;
import 'modules/dio.dart' as _i916;
import 'modules/shared_preference_module.dart' as _i890;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final sharedPrefModule = _$SharedPrefModule();
    final dioModule = _$DioModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => sharedPrefModule.provideSharedPref(),
      preResolve: true,
    );
    gh.lazySingleton<_i361.Dio>(() => dioModule.provideDio());
    gh.lazySingleton<_i528.PrettyDioLogger>(() => dioModule.providePrettyDio());
    gh.lazySingleton<_i146.SecureStorageService>(
      () => _i146.SecureStorageService(),
    );
    gh.lazySingleton<_i931.TokenInterecptor>(
      () => _i931.TokenInterecptor(gh<_i146.SecureStorageService>()),
    );
    return this;
  }
}

class _$SharedPrefModule extends _i890.SharedPrefModule {}

class _$DioModule extends _i916.DioModule {}
