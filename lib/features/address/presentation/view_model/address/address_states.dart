import 'package:equatable/equatable.dart';
import 'package:flowerecommeric/core/state_status/state_status.dart';
import 'package:flowerecommeric/features/address/domain/entities/governorate_entity.dart';
import 'package:flowerecommeric/features/address/domain/entities/state_entity.dart';

import '../../../domain/entities/address_entity.dart';

class   AddressStates extends Equatable {
 final StateStatus<List<AddressEntity>>addAddressStateStatus;
 final StateStatus<List<AddressEntity>>updateAddressStateStatus;
 final StateStatus<List<AddressEntity>>getAllAddressStateStatus;
 final StateStatus<List<AddressEntity>>deleteAddressStateStatus;
 final StateStatus<List<GovernorateEntity>>governorates;
 final StateStatus<List<StateEntity>>states;

 const AddressStates({
   this.addAddressStateStatus=const StateStatus.initial(),
  this.updateAddressStateStatus=const StateStatus.initial(),
  this.getAllAddressStateStatus=const StateStatus.initial(),
  this.deleteAddressStateStatus=const StateStatus.initial(),
  this.governorates=const StateStatus.initial(),
   this.states=const StateStatus.initial()

});
 AddressStates copyWith({
   StateStatus<List<AddressEntity>>?addAddressStateStatus,
    StateStatus<List<AddressEntity>>?updateAddressStateStatus,
    StateStatus<List<AddressEntity>>?getAllAddressStateStatus,
    StateStatus<List<AddressEntity>>?deleteAddressStateStatus,
   StateStatus<List<GovernorateEntity>>?governorates,
   StateStatus<List<StateEntity>>?states
}){
  return AddressStates(
     addAddressStateStatus: addAddressStateStatus??this.addAddressStateStatus,
    updateAddressStateStatus: updateAddressStateStatus??this.updateAddressStateStatus,

    getAllAddressStateStatus: getAllAddressStateStatus??this.getAllAddressStateStatus,
    deleteAddressStateStatus: deleteAddressStateStatus??this.deleteAddressStateStatus,
governorates: governorates??this.governorates,
      states: states??this.states

  );
 }
 @override
  List<Object?> get props => [
    addAddressStateStatus,
   governorates,
   updateAddressStateStatus,
   deleteAddressStateStatus,
   getAllAddressStateStatus,
   states
 ];
}