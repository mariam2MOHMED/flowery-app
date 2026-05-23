import 'package:flowerecommeric/features/address/api/models/address_request.dart';

sealed class AddressIntent {
  const AddressIntent();
}

final class AddAddressIntent extends AddressIntent {
  final AddressRequest request;

  const AddAddressIntent(this.request);
}

final class UpdateAddressIntent extends AddressIntent {
  final String id;
  final AddressRequest request;

  const UpdateAddressIntent({
    required this.id,
    required this.request,
  });
}

final class DeleteAddressIntent extends AddressIntent {
  final String id;

  const DeleteAddressIntent(this.id);
}

final class GetAllAddressesIntent extends AddressIntent {
  const GetAllAddressesIntent();
}

final class GetAllGovernoratesIntent extends AddressIntent {
  const GetAllGovernoratesIntent();
}
final class GetAllStatesIntent extends AddressIntent {
 final String  governorateId;
  const GetAllStatesIntent(this.governorateId);
}