import '../../../../core/result/result.dart';
import '../../api/models/address_request.dart';
import '../entities/address_entity.dart';
import '../entities/governorate_entity.dart';
import '../entities/state_entity.dart';

abstract class AddressRepo {
  Future<Result<List<AddressEntity>>>addAddress(AddressRequest request);
  Future<Result<List<AddressEntity>>>updateAddress(AddressRequest request,
      String id);
  Future<Result<List<AddressEntity>>>getAllAddresses();
  Future<Result<List<AddressEntity>>>deleteAddress(String id);
  Future<Result<List<GovernorateEntity>>> getAllGovernorates();
  Future<Result<List<StateEntity>>> getAllStates(String governorateId);
}