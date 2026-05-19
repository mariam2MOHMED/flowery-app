import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flowerecommeric/core/constants/end_point_constants.dart';
import 'package:flowerecommeric/features/profile/api/model/edit_profile/edit_profile_request.dart';
import 'package:flowerecommeric/features/profile/api/model/edit_profile/edit_profile_response.dart';
import 'package:flowerecommeric/features/profile/api/model/reset_password/reset_password_request.dart';
import 'package:flowerecommeric/features/profile/api/model/upload_profile_response.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

import '../../../../core/constants/api_parameters.dart';
import '../model/get_user_profile_data.dart';
import '../model/reset_password/reset_password_response.dart';
part 'profile_client_services.g.dart';

@RestApi()
@injectable
abstract class ProfileClient{
  @factoryMethod
  factory ProfileClient(Dio dio)=_ProfileClient;
  @GET(ApiEndPoints.getProfileEndPoint)
  Future<GetUserProfileData>getProfileData();
  @MultiPart()
  @PUT(ApiEndPoints.uploadProfileEndPoint)
 Future<UploadProfilePhotoResponse>uploadPhoto(@Part(name: ApiParameters.photo) MultipartFile photo);
  @PUT(ApiEndPoints.editProfileEndPoint)
  Future<EditProfileResponse>editProfile(@Body() EditProfileRequest request);
  @PATCH(ApiEndPoints.changePasswordEndPoint)
  Future<ResetPasswordResponse>changePassword(@Body() ResetPasswordRequest request);
}


