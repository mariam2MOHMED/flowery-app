// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'addresses_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddressesResponse _$AddressesResponseFromJson(Map<String, dynamic> json) =>
    AddressesResponse(
      message: json['message'] as String?,
      addresses: (json['addresses'] as List<dynamic>?)
          ?.map((e) => Addresses.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AddressesResponseToJson(AddressesResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'addresses': instance.addresses,
    };

Addresses _$AddressesFromJson(Map<String, dynamic> json) => Addresses(
  street: json['street'] as String?,
  phone: json['phone'] as String?,
  city: json['city'] as String?,
  lat: json['lat'] as String?,
  long: json['long'] as String?,
  username: json['username'] as String?,
  Id: json['_id'] as String?,
);

Map<String, dynamic> _$AddressesToJson(Addresses instance) => <String, dynamic>{
  'street': instance.street,
  'phone': instance.phone,
  'city': instance.city,
  'lat': instance.lat,
  'long': instance.long,
  'username': instance.username,
  '_id': instance.Id,
};
