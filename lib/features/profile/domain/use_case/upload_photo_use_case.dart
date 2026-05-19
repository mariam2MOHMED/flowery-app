import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/result/result.dart';
import '../../api/model/upload_profile_response.dart';
import '../repo/profile_repo.dart';

@injectable
class UploadPhotoUseCase{
  final ProfileRepo _profileRepo;
  const UploadPhotoUseCase(this._profileRepo);
  Future<Result<UploadProfilePhotoResponse>> uploadPhoto(XFile photo)async{
    return await _profileRepo.uploadPhoto(photo);
  }
}