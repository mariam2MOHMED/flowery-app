import 'package:flowerecommeric/core/result/result.dart';
import 'package:flowerecommeric/features/address/api/models/address_request.dart';
import 'package:flowerecommeric/features/address/data/data_source/address_data_source.dart';
import 'package:flowerecommeric/features/address/domain/entities/address_entity.dart';
import 'package:flowerecommeric/features/address/domain/entities/governorate_entity.dart';
import 'package:flowerecommeric/features/address/domain/entities/state_entity.dart';
import 'package:flowerecommeric/features/address/domain/repo/address_repo.dart';
import 'package:injectable/injectable.dart';
@Injectable(as: AddressRepo)
class AddressRepoImpl implements AddressRepo{
  final AddressDataSource _dataSource;
  const AddressRepoImpl(this._dataSource);
  @override
  Future<Result<List<AddressEntity>>> addAddress(AddressRequest request) async{
  return await _dataSource.addAddress(request);
  }

  @override
  Future<Result<List<AddressEntity>>> deleteAddress(String id) async {
    return await _dataSource.deleteAddress(id);

  }

  @override
  Future<Result<List<AddressEntity>>> getAllAddresses() async {
    return await _dataSource.getAllAddresses();

  }

  @override
  Future<Result<List<AddressEntity>>> updateAddress(AddressRequest request, String id) async {
    return await _dataSource.updateAddress(request, id);

  }

  @override
  Future<Result<List<GovernorateEntity>>> getAllGovernorates()async {
   return await _dataSource.getAllGovernorates() ;
  }

  @override
  Future<Result<List<StateEntity>>> getAllStates(String governorateId) async{
    return await _dataSource.getAllStates(governorateId);
  }
}