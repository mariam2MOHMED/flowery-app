import 'package:equatable/equatable.dart';

class StateEntity extends Equatable {

  final String id;
  final String governorateId;
  final String cityNameAr;
  final String cityNameEn;

  const StateEntity({
    required this.id,
    required this.governorateId,
    required this.cityNameAr,
    required this.cityNameEn,
  });

  @override
  List<Object?> get props => [
    id,
    governorateId,
    cityNameAr,
    cityNameEn,
  ];
}