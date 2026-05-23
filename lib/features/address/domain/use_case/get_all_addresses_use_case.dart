import 'package:flowerecommeric/features/address/domain/repo/address_repo.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/result/result.dart';
import '../entities/address_entity.dart';

@injectable
class GetAllAddressesUseCase {
  final AddressRepo _addressRepo;
  const GetAllAddressesUseCase(this._addressRepo);
  Future<Result<List<AddressEntity>>> getAllAddresses() async {
    return await _addressRepo.getAllAddresses();

  }
}