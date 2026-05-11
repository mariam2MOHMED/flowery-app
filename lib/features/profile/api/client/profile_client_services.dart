import 'package:dio/dio.dart';
import 'package:flowerecommeric/core/constants/end_point_constants.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

import '../model/get_user_profile_data.dart';
part 'profile_client_services.g.dart';

@RestApi()
@injectable
abstract class ProfileClient{
  @factoryMethod
  factory ProfileClient(Dio dio)=_ProfileClient;
  @GET(ApiEndPoints.getProfileEndPoint)
  Future<GetUserProfileData>getProfileData();
}


