import 'package:equatable/equatable.dart';

class GovernorateEntity extends Equatable {
  final String id;
  final String governorateNameAr;
  final String governorateNameEn;

  const GovernorateEntity({
    required this.id,
    required this.governorateNameAr,
    required this.governorateNameEn,
  });

  @override
  List<Object?> get props => [
    id,
    governorateNameAr,
    governorateNameEn,
  ];
}