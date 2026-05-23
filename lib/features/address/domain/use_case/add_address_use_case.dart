import 'package:flowerecommeric/features/address/domain/repo/address_repo.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/result/result.dart';
import '../../api/models/address_request.dart';
import '../entities/address_entity.dart';

@injectable
class AddAddressUseCase {
  final AddressRepo _addressRepo;
  const AddAddressUseCase(this._addressRepo);
  Future<Result<List<AddressEntity>>> addAddress(AddressRequest request) async{
    return await _addressRepo.addAddress(request);
  }
}