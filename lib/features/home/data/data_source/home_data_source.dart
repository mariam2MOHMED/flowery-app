import 'package:flowerecommeric/core/result/result.dart';

import '../../domain/entity/home_entity.dart';

abstract class HomeRemoteDataSource{
  Future<Result<HomeEntity>>getHomeData();
}