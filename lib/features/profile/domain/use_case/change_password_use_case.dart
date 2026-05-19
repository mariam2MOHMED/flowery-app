import 'package:injectable/injectable.dart';

import '../../../../core/result/result.dart';
import '../../api/model/reset_password/reset_password_request.dart';
import '../../api/model/reset_password/reset_password_response.dart';
import '../repo/profile_repo.dart';

@injectable
class ChangePasswordUseCase {
  final ProfileRepo _profileRepo;
  const ChangePasswordUseCase(this._profileRepo);
  Future<Result<ResetPasswordResponse>> changePassword(ResetPasswordRequest request)async {
    return await _profileRepo.changePassword(request);
  }
}