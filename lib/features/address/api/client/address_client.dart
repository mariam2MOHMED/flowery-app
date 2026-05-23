import 'package:dio/dio.dart';
import 'package:flowerecommeric/core/constants/api_parameters.dart';
import 'package:flowerecommeric/features/address/api/models/address_request.dart';
import 'package:flowerecommeric/features/address/api/models/addresses_response.dart';

import 'package:injectable/injectable.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/retrofit.dart';

import '../../../../core/constants/end_point_constants.dart';
part 'address_client.g.dart';
@RestApi()
@injectable
abstract class AddressClient{
@factoryMethod
  factory AddressClient(Dio dio)=_AddressClient;
@PATCH(ApiEndPoints.addressEndPoint)
  Future<AddressesResponse>addAddress(@Body()AddressRequest request);
@PATCH("${ApiEndPoints.addressEndPoint}/${ApiParameters.id}")
Future<AddressesResponse>updateAddress(@Body()AddressRequest request,
    @Path()String id);
@GET(ApiEndPoints.addressEndPoint)
Future<AddressesResponse>getAllAddresses();
@PATCH("${ApiEndPoints.addressEndPoint}/${ApiParameters.id}")
Future<AddressesResponse>deleteAddress(@Path()String id);
}