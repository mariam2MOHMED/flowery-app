import 'package:injectable/injectable.dart';

import '../../../../core/result/result.dart';
import '../entities/governorate_entity.dart';
import '../repo/address_repo.dart';

@injectable
class GetAllGovernoratesUseCase {
  final AddressRepo _addressRepo;
  const GetAllGovernoratesUseCase(this._addressRepo);
  Future<Result<List<GovernorateEntity>>> getAllGovernorates()async {
    return await _addressRepo.getAllGovernorates() ;
  }
}