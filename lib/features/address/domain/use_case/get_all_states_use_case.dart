import 'package:injectable/injectable.dart';

import '../../../../core/result/result.dart';
import '../entities/governorate_entity.dart';
import '../entities/state_entity.dart';
import '../repo/address_repo.dart';

@injectable
class GetAllStatesUseCase {
  final AddressRepo _addressRepo;
  const GetAllStatesUseCase(this._addressRepo);
  Future<Result<List<StateEntity>>> getAllStates(String governorateId) async{
    return await _addressRepo.getAllStates(governorateId);
  }
}