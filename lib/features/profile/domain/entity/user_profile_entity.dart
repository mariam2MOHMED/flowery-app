import 'package:equatable/equatable.dart';

class UserProfileEntity extends Equatable {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String gender;
  final String phone;
  final String photo;
  final String role;
  final List<dynamic> wishlist;
  final List<dynamic> addresses;
  final String createdAt;
  final bool resetCodeVerified;
  final String passwordChangedAt;

  const UserProfileEntity({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.gender,
    required this.phone,
    required this.photo,
    required this.role,
    required this.wishlist,
    required this.addresses,
    required this.createdAt,
    required this.resetCodeVerified,
    required this.passwordChangedAt,
  });



  @override
  List<Object?> get props => [
    id,
    firstName,
    lastName,
    email,
    gender,
    phone,
    photo,
    role,
    wishlist,
    addresses,
    createdAt,
    resetCodeVerified,
    passwordChangedAt,
  ];
}