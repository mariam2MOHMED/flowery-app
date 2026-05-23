import 'package:flowerecommeric/core/errors/response_exceptions.dart';
import 'package:flowerecommeric/core/result/result.dart';
import 'package:flowerecommeric/core/state_status/state_status.dart';
import 'package:flowerecommeric/features/address/domain/entities/governorate_entity.dart';
import 'package:flowerecommeric/features/address/domain/entities/state_entity.dart';
import 'package:flowerecommeric/features/address/domain/use_case/add_address_use_case.dart';
import 'package:flowerecommeric/features/address/domain/use_case/delete_address_use_case.dart';
import 'package:flowerecommeric/features/address/domain/use_case/get_all_addresses_use_case.dart';
import 'package:flowerecommeric/features/address/domain/use_case/get_all_governorates_use_case.dart';
import 'package:flowerecommeric/features/address/domain/use_case/get_all_states_use_case.dart';
import 'package:flowerecommeric/features/address/domain/use_case/update_address_use_case.dart';
import 'package:flowerecommeric/features/address/presentation/view_model/address/address_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'address_intent.dart';
@injectable
class AddressCubit extends Cubit<AddressStates>{
  final GetAllGovernoratesUseCase _allGovernoratesUseCase;
  final GetAllStatesUseCase _allStatesUseCase;
  final AddAddressUseCase _addAddressUseCase;
  final UpdateAddressUseCase _updateAddressUseCase;
  final DeleteAddressUseCase _deleteAddressUseCase;
  final GetAllAddressesUseCase _getAllAddressesUseCase;
  AddressCubit(this._allGovernoratesUseCase,
      this._allStatesUseCase,
      this._addAddressUseCase,
      this._updateAddressUseCase,
      this._deleteAddressUseCase,
      this._getAllAddressesUseCase):super(const  AddressStates() );

  Future<void> doIntent(AddressIntent intent) async {

    switch (intent) {
  
      case AddAddressIntent():
        // TODO: Handle this case.
        throw UnimplementedError();
      case UpdateAddressIntent():
        // TODO: Handle this case.
        throw UnimplementedError();
      case DeleteAddressIntent():
        // TODO: Handle this case.
        throw UnimplementedError();
      case GetAllAddressesIntent():
        // TODO: Handle this case.
        throw UnimplementedError();
      case GetAllGovernoratesIntent():
       _getAllGovernorates();
      case GetAllStatesIntent():
        _getStatesFiltered(intent.governorateId);
    }
  }

  void _getAllGovernorates() async{
    
    final result=await _allGovernoratesUseCase.getAllGovernorates();
    switch(result){
      
      case SuccessResult<List<GovernorateEntity>>():
        emit(
            state.copyWith(
                governorates: StateStatus.success(result.data)
        ));
      case FailedResult<List<GovernorateEntity>>():
        emit(
            state.copyWith(
                governorates: StateStatus.failure(ResponseException(message: result.error))
            ));
    }
 
  }

  void _getStatesFiltered(String governorateId)async {
    final result=await _allStatesUseCase.getAllStates(governorateId);
    switch(result){
      
      case SuccessResult<List<StateEntity>>():
        emit(
          state.copyWith(
            states: StateStatus.success(result.data)
          )
        );
      case FailedResult<List<StateEntity>>():
        emit(
            state.copyWith(
                states: StateStatus.failure(ResponseException(message: result.error))
            )
        );
    }
  }
  
    }