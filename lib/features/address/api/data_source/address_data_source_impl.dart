import 'dart:convert';

import 'package:flowerecommeric/core/constants/assets_constants.dart';
import 'package:flowerecommeric/core/result/result.dart';
import 'package:flowerecommeric/core/safe_api_call/safe_api_call.dart';
import 'package:flowerecommeric/features/address/api/client/address_client.dart';
import 'package:flowerecommeric/features/address/api/models/address_request.dart';
import 'package:flowerecommeric/features/address/domain/entities/address_entity.dart';
import 'package:flowerecommeric/features/address/domain/entities/governorate_entity.dart';
import 'package:flowerecommeric/features/address/domain/entities/state_entity.dart';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';

import '../../data/data_source/address_data_source.dart';

@Injectable(as: AddressDataSource)
class AddressDataSourceImpl implements AddressDataSource {
  final AddressClient _addressClient;

  const AddressDataSourceImpl(this._addressClient);

  @override
  Future<Result<List<AddressEntity>>> addAddress(AddressRequest request) {
    return safeCall(() async {
      final response = await _addressClient.addAddress(request);
      final addresses = response.addresses!.map((e) => e.toEntity()).toList();
      return addresses;
    });
  }

  @override
  Future<Result<List<AddressEntity>>> deleteAddress(String id) {
    return safeCall(() async {
      final response = await _addressClient.deleteAddress(id);
      final addresses = response.addresses!.map((e) => e.toEntity()).toList();
      return addresses;
    });
  }

  @override
  Future<Result<List<AddressEntity>>> getAllAddresses() {
    return safeCall(() async {
      final response = await _addressClient.getAllAddresses();
      final addresses = response.addresses!.map((e) => e.toEntity()).toList();
      return addresses;
    });
  }

  @override
  Future<Result<List<AddressEntity>>> updateAddress(
    AddressRequest request,
    String id,
  ) {
    return safeCall(() async {
      final response = await _addressClient.updateAddress(request, id);
      final addresses = response.addresses!.map((e) => e.toEntity()).toList();
      return addresses;
    });
  }

  @override
  Future<Result<List<GovernorateEntity>>> getAllGovernorates() async {
    try {
      final jsonString = await rootBundle.loadString(AssetsManager.cities);
      final List<dynamic> jsonData = json.decode(jsonString);
      final governoratesTable = jsonData[2] as Map<String, dynamic>;
      final governorates = governoratesTable['data'] as List;
      final successData = governorates
          .map(
            (e) => GovernorateEntity(
              id: e['id'],
              governorateNameAr: e['governorate_name_ar'],
              governorateNameEn: e['governorate_name_en'],
            ),
          )
          .toList();
      return SuccessResult(successData);
    } catch (error) {
      return FailedResult(error.toString());
    }
  }

  @override
  Future<Result<List<StateEntity>>> getAllStates(String governorateId) async {
    try {
      final jsonString = await rootBundle.loadString(AssetsManager.states);
      final List<dynamic> jsonData = json.decode(jsonString);
      final stateTable = jsonData[2] as Map<String, dynamic>;
      final stateData = stateTable['data'] as List<dynamic>;
      final filteredCities = stateData
          .where((e) => e['governorate_id'] == governorateId)
          .map(
            (state) => StateEntity(
              id: state['id'],
              governorateId: state['governorate_id'],
              cityNameAr: state['city_name_ar'],
              cityNameEn: state['city_name_en'],
            ),
          )
          .toList();
      return SuccessResult(filteredCities);
    } catch (error) {
      return FailedResult(error.toString());
    }
  }
}
