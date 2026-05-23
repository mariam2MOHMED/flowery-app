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
import 'package:image_picker/image_picker.dart' as _i183;
import 'package:injectable/injectable.dart' as _i526;
import 'package:pretty_dio_logger/pretty_dio_logger.dart' as _i528;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../features/address/api/client/address_client.dart' as _i620;
import '../../features/address/api/data_source/address_data_source_impl.dart'
    as _i680;
import '../../features/address/data/data_source/address_data_source.dart'
    as _i690;
import '../../features/address/data/repo/address_Repo_impl.dart' as _i782;
import '../../features/address/domain/repo/address_repo.dart' as _i366;
import '../../features/address/domain/use_case/add_address_use_case.dart'
    as _i950;
import '../../features/address/domain/use_case/delete_address_use_case.dart'
    as _i864;
import '../../features/address/domain/use_case/get_all_addresses_use_case.dart'
    as _i437;
import '../../features/address/domain/use_case/get_all_governorates_use_case.dart'
    as _i167;
import '../../features/address/domain/use_case/get_all_states_use_case.dart'
    as _i98;
import '../../features/address/domain/use_case/update_address_use_case.dart'
    as _i321;
import '../../features/address/presentation/view_model/address/address_cubit.dart'
    as _i617;
import '../../features/auth/api/client/auth_api_services.dart' as _i896;
import '../../features/auth/api/data_source_impl/auth_data_source_impl.dart'
    as _i557;
import '../../features/auth/data/data_source/auth_data_source.dart' as _i364;
import '../../features/auth/data/repo/auth_repo.dart' as _i607;
import '../../features/auth/domain/repo/auth_repo_impl.dart' as _i206;
import '../../features/auth/domain/use_case/login_use_case.dart' as _i973;
import '../../features/auth/domain/use_case/register_use_case.dart' as _i463;
import '../../features/auth/presentation/view_model/login/login_cubit.dart'
    as _i1020;
import '../../features/auth/presentation/view_model/register/register_cubit.dart'
    as _i70;
import '../../features/cart/api/client/cart_client.dart' as _i5;
import '../../features/cart/api/data_source/cart_data_source_impl.dart'
    as _i631;
import '../../features/cart/data/data_source/cart_data_source.dart' as _i851;
import '../../features/cart/data/repo/cart_repo_impl.dart' as _i234;
import '../../features/cart/domain/repo/cart_repo.dart' as _i379;
import '../../features/cart/domain/use_case/add_to_cart_use_case.dart' as _i956;
import '../../features/cart/domain/use_case/delete_cart_item_use_case.dart'
    as _i903;
import '../../features/cart/domain/use_case/get_all_cart_items_use_case.dart'
    as _i197;
import '../../features/cart/domain/use_case/update_cart_quantity_use_case.dart'
    as _i678;
import '../../features/cart/presentation/view_model/cart_cubit.dart' as _i818;
import '../../features/home/api/client/home_api_services.dart' as _i974;
import '../../features/home/api/data_source/home_data_source_impl.dart'
    as _i372;
import '../../features/home/data/data_source/home_data_source.dart' as _i68;
import '../../features/home/data/repo/home_repo_impl.dart' as _i1024;
import '../../features/home/domain/repo/home_repo.dart' as _i280;
import '../../features/home/domain/use_case/get_home_data_use_case.dart'
    as _i1031;
import '../../features/home/presentation/view_model/home/home_cubit.dart'
    as _i369;
import '../../features/profile/api/client/profile_client_services.dart'
    as _i530;
import '../../features/profile/api/data_source_impl/profile_data_source_impl.dart'
    as _i473;
import '../../features/profile/data/data_source/profile_data_soure.dart'
    as _i1016;
import '../../features/profile/data/repo_impl/profile_repo_impl.dart' as _i481;
import '../../features/profile/domain/repo/profile_repo.dart' as _i364;
import '../../features/profile/domain/use_case/change_password_use_case.dart'
    as _i342;
import '../../features/profile/domain/use_case/edit_profile_use_case.dart'
    as _i99;
import '../../features/profile/domain/use_case/get_about_us_use_case.dart'
    as _i638;
import '../../features/profile/domain/use_case/get_profile_data_use_case.dart'
    as _i280;
import '../../features/profile/domain/use_case/upload_photo_use_case.dart'
    as _i970;
import '../../features/profile/presentation/view_model/change_password/change_password_cubit.dart'
    as _i534;
import '../../features/profile/presentation/view_model/profile/profile_cubit.dart'
    as _i191;
import '../interceptor/token_interecptor.dart' as _i931;
import '../local_storage/secure_storage.dart' as _i146;
import '../providers/app_config_provider.dart' as _i56;
import 'modules/dio.dart' as _i916;
import 'modules/image_picker_module.dart' as _i321;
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
    final imagePickerModule = _$ImagePickerModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => sharedPrefModule.provideSharedPref(),
      preResolve: true,
    );
    gh.lazySingleton<_i528.PrettyDioLogger>(() => dioModule.providePrettyDio());
    gh.lazySingleton<_i183.ImagePicker>(
      () => imagePickerModule.provideImagePicker(),
    );
    gh.lazySingleton<_i146.SecureStorageService>(
      () => _i146.SecureStorageService(),
    );
    gh.lazySingleton<_i931.TokenInterecptor>(
      () => _i931.TokenInterecptor(gh<_i146.SecureStorageService>()),
    );
    gh.singleton<_i56.AppConfigProvider>(
      () => _i56.AppConfigProvider(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i361.Dio>(
      () => dioModule.provideDio(
        gh<_i931.TokenInterecptor>(),
        gh<_i528.PrettyDioLogger>(),
      ),
    );
    gh.factory<_i620.AddressClient>(() => _i620.AddressClient(gh<_i361.Dio>()));
    gh.factory<_i896.AuthApiServices>(
      () => _i896.AuthApiServices(gh<_i361.Dio>()),
    );
    gh.factory<_i5.CartClientServices>(
      () => _i5.CartClientServices(gh<_i361.Dio>()),
    );
    gh.factory<_i974.HomeClient>(() => _i974.HomeClient(gh<_i361.Dio>()));
    gh.factory<_i530.ProfileClient>(() => _i530.ProfileClient(gh<_i361.Dio>()));
    gh.factory<_i68.HomeRemoteDataSource>(
      () => _i372.HomeRemoteDataSourceImpl(gh<_i974.HomeClient>()),
    );
    gh.factory<_i851.CartDataSource>(
      () => _i631.CartDataSourceImpl(gh<_i5.CartClientServices>()),
    );
    gh.factory<_i690.AddressDataSource>(
      () => _i680.AddressDataSourceImpl(gh<_i620.AddressClient>()),
    );
    gh.factory<_i366.AddressRepo>(
      () => _i782.AddressRepoImpl(gh<_i690.AddressDataSource>()),
    );
    gh.factory<_i1016.ProfileDataSource>(
      () => _i473.ProfileDataSourceImpl(gh<_i530.ProfileClient>()),
    );
    gh.factory<_i364.AuthRemoteDataSource>(
      () => _i557.AuthRemoteDataSourceImpl(gh<_i896.AuthApiServices>()),
    );
    gh.factory<_i280.HomeRepo>(
      () => _i1024.HomeRepoImpl(gh<_i68.HomeRemoteDataSource>()),
    );
    gh.factory<_i379.CartRepo>(
      () => _i234.CartRepoImpl(gh<_i851.CartDataSource>()),
    );
    gh.factory<_i364.ProfileRepo>(
      () => _i481.ProfileRepoeImpl(gh<_i1016.ProfileDataSource>()),
    );
    gh.factory<_i1031.GetHomeDataUseCase>(
      () => _i1031.GetHomeDataUseCase(gh<_i280.HomeRepo>()),
    );
    gh.factory<_i956.AddToCartUseCase>(
      () => _i956.AddToCartUseCase(gh<_i379.CartRepo>()),
    );
    gh.factory<_i903.DeleteCartItemUseCase>(
      () => _i903.DeleteCartItemUseCase(gh<_i379.CartRepo>()),
    );
    gh.factory<_i197.GetAllCartItemsUseCase>(
      () => _i197.GetAllCartItemsUseCase(gh<_i379.CartRepo>()),
    );
    gh.factory<_i678.UpdateCartQuantityUseCase>(
      () => _i678.UpdateCartQuantityUseCase(gh<_i379.CartRepo>()),
    );
    gh.factory<_i342.ChangePasswordUseCase>(
      () => _i342.ChangePasswordUseCase(gh<_i364.ProfileRepo>()),
    );
    gh.factory<_i99.EditProfileUseCase>(
      () => _i99.EditProfileUseCase(gh<_i364.ProfileRepo>()),
    );
    gh.factory<_i638.GetAboutUsUseCase>(
      () => _i638.GetAboutUsUseCase(gh<_i364.ProfileRepo>()),
    );
    gh.factory<_i280.GetProfileDataUseCase>(
      () => _i280.GetProfileDataUseCase(gh<_i364.ProfileRepo>()),
    );
    gh.factory<_i970.UploadPhotoUseCase>(
      () => _i970.UploadPhotoUseCase(gh<_i364.ProfileRepo>()),
    );
    gh.factory<_i950.AddAddressUseCase>(
      () => _i950.AddAddressUseCase(gh<_i366.AddressRepo>()),
    );
    gh.factory<_i864.DeleteAddressUseCase>(
      () => _i864.DeleteAddressUseCase(gh<_i366.AddressRepo>()),
    );
    gh.factory<_i437.GetAllAddressesUseCase>(
      () => _i437.GetAllAddressesUseCase(gh<_i366.AddressRepo>()),
    );
    gh.factory<_i167.GetAllGovernoratesUseCase>(
      () => _i167.GetAllGovernoratesUseCase(gh<_i366.AddressRepo>()),
    );
    gh.factory<_i98.GetAllStatesUseCase>(
      () => _i98.GetAllStatesUseCase(gh<_i366.AddressRepo>()),
    );
    gh.factory<_i321.UpdateAddressUseCase>(
      () => _i321.UpdateAddressUseCase(gh<_i366.AddressRepo>()),
    );
    gh.factory<_i607.AuthRepo>(
      () => _i206.AuthRepoImpl(gh<_i364.AuthRemoteDataSource>()),
    );
    gh.factory<_i369.HomeCubit>(
      () => _i369.HomeCubit(gh<_i1031.GetHomeDataUseCase>()),
    );
    gh.factory<_i818.CartCubit>(
      () => _i818.CartCubit(
        gh<_i956.AddToCartUseCase>(),
        gh<_i678.UpdateCartQuantityUseCase>(),
        gh<_i903.DeleteCartItemUseCase>(),
        gh<_i197.GetAllCartItemsUseCase>(),
      ),
    );
    gh.factory<_i534.ChangePasswordCubit>(
      () => _i534.ChangePasswordCubit(
        gh<_i342.ChangePasswordUseCase>(),
        gh<_i146.SecureStorageService>(),
      ),
    );
    gh.factory<_i191.ProfileCubit>(
      () => _i191.ProfileCubit(
        gh<_i280.GetProfileDataUseCase>(),
        gh<_i638.GetAboutUsUseCase>(),
        gh<_i970.UploadPhotoUseCase>(),
        gh<_i99.EditProfileUseCase>(),
      ),
    );
    gh.factory<_i617.AddressCubit>(
      () => _i617.AddressCubit(
        gh<_i167.GetAllGovernoratesUseCase>(),
        gh<_i98.GetAllStatesUseCase>(),
        gh<_i950.AddAddressUseCase>(),
        gh<_i321.UpdateAddressUseCase>(),
        gh<_i864.DeleteAddressUseCase>(),
        gh<_i437.GetAllAddressesUseCase>(),
      ),
    );
    gh.factory<_i973.LoginUseCase>(
      () => _i973.LoginUseCase(gh<_i607.AuthRepo>()),
    );
    gh.factory<_i463.RegisterUseCase>(
      () => _i463.RegisterUseCase(gh<_i607.AuthRepo>()),
    );
    gh.factory<_i1020.LoginCubit>(
      () => _i1020.LoginCubit(
        gh<_i973.LoginUseCase>(),
        gh<_i146.SecureStorageService>(),
      ),
    );
    gh.factory<_i70.RegisterCubit>(
      () => _i70.RegisterCubit(gh<_i463.RegisterUseCase>()),
    );
    return this;
  }
}

class _$SharedPrefModule extends _i890.SharedPrefModule {}

class _$DioModule extends _i916.DioModule {}

class _$ImagePickerModule extends _i321.ImagePickerModule {}
