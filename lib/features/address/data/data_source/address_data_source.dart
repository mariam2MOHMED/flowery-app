import 'package:flowerecommeric/core/result/result.dart';
import 'package:flowerecommeric/features/address/domain/entities/governorate_entity.dart';
import 'package:flowerecommeric/features/address/domain/entities/state_entity.dart';

import '../../api/models/address_request.dart';
import '../../domain/entities/address_entity.dart';

abstract class AddressDataSource {
  Future<Result<List<AddressEntity>>>addAddress(AddressRequest request);
  Future<Result<List<AddressEntity>>>updateAddress(AddressRequest request,
     String id);
  Future<Result<List<AddressEntity>>>getAllAddresses();
  Future<Result<List<AddressEntity>>>deleteAddress(String id);
Future<Result<List<GovernorateEntity>>> getAllGovernorates();
  Future<Result<List<StateEntity>>> getAllStates(String governorateId);

}