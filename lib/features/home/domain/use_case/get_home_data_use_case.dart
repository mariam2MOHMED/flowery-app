import 'package:injectable/injectable.dart';

import '../../../../core/result/result.dart';
import '../entity/home_entity.dart';
import '../repo/home_repo.dart';

@injectable
class GetHomeDataUseCase{
  final HomeRepo _homeRepo;
  const GetHomeDataUseCase(this._homeRepo);
  Future<Result<HomeEntity>>getHomeData()async{
    return await _homeRepo.getHomeData();
  }
}