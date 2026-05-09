import 'package:flowerecommeric/core/result/result.dart';

import 'package:injectable/injectable.dart';

import '../../domain/entity/home_entity.dart';
import '../../domain/repo/home_repo.dart';
import '../data_source/home_data_source.dart';
@Injectable(as: HomeRepo)
class HomeRepoImpl implements HomeRepo{
  final HomeRemoteDataSource _remoteDataSource;
  const HomeRepoImpl(this._remoteDataSource);
  @override
  Future<Result<HomeEntity>> getHomeData()async{
return await _remoteDataSource.getHomeData();
  }

}