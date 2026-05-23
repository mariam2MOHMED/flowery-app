import 'package:flowerecommeric/features/address/domain/entities/address_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'addresses_response.g.dart';

@JsonSerializable()
class AddressesResponse {
  @JsonKey(name: "message")
  final String? message;
  @JsonKey(name: "addresses")
  final List<Addresses>? addresses;

  AddressesResponse ({
    this.message,
    this.addresses,
  });

  factory AddressesResponse.fromJson(Map<String, dynamic> json) {
    return _$AddressesResponseFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$AddressesResponseToJson(this);
  }
}

@JsonSerializable()
class Addresses {
  @JsonKey(name: "street")
  final String? street;
  @JsonKey(name: "phone")
  final String? phone;
  @JsonKey(name: "city")
  final String? city;
  @JsonKey(name: "lat")
  final String? lat;
  @JsonKey(name: "long")
  final String? long;
  @JsonKey(name: "username")
  final String? username;
  @JsonKey(name: "_id")
  final String? Id;

  Addresses ({
    this.street,
    this.phone,
    this.city,
    this.lat,
    this.long,
    this.username,
    this.Id,
  });

  factory Addresses.fromJson(Map<String, dynamic> json) {
    return _$AddressesFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$AddressesToJson(this);
  }
  AddressEntity toEntity(){
    return AddressEntity(id: Id!,
        street: street!,
        phone: phone!,
        city: city!,
        lat: lat!, long: long!, username: username!);
  }
}


