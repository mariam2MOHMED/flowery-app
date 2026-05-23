import 'package:flowerecommeric/core/result/result.dart';
import 'package:flowerecommeric/features/address/domain/repo/address_repo.dart';
import 'package:injectable/injectable.dart';

import '../../api/models/address_request.dart';
import '../entities/address_entity.dart';

@injectable
class UpdateAddressUseCase {
  final AddressRepo _addressRepo;
  const UpdateAddressUseCase(this._addressRepo);
  Future<Result<List<AddressEntity>>> updateAddress(AddressRequest request, String id) async {
    return await _addressRepo.updateAddress(request, id);

  }
}