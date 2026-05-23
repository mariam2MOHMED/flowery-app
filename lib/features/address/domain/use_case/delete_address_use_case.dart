import 'package:flowerecommeric/features/address/domain/repo/address_repo.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/result/result.dart';
import '../entities/address_entity.dart';

@injectable
class DeleteAddressUseCase {
  final AddressRepo _addressRepo;
  const DeleteAddressUseCase(this._addressRepo);
  Future<Result<List<AddressEntity>>> deleteAddress(String id) async {
    return await _addressRepo.deleteAddress(id);

  }
}