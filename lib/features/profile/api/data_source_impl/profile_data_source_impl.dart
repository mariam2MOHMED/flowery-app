import 'dart:convert';

import 'package:flowerecommeric/core/constants/app_constants.dart';
import 'package:flowerecommeric/core/constants/assets_constants.dart';
import 'package:flowerecommeric/core/result/result.dart';
import 'package:flowerecommeric/core/safe_api_call/safe_api_call.dart';
import 'package:flowerecommeric/features/profile/api/model/about_us/about_us_model.dart';
import 'package:flutter/services.dart';

import 'package:injectable/injectable.dart';

import '../../data/data_source/profile_data_soure.dart';
import '../../domain/entity/user_profile_entity.dart';
import '../client/profile_client_services.dart';
@Injectable(as:ProfileDataSource )
class ProfileDataSourceImpl implements ProfileDataSource{
 final ProfileClient _profileClient;
 const ProfileDataSourceImpl(this._profileClient);
  @override
  Future<Result<UserProfileData>> getUserData() async{
    return safeCall(()async{
      final user=await _profileClient.getProfileData();
      return user.user!.toEntity();
    });
  }

  @override
  Future<Result<List<AboutUsModel>>> getAboutSections(String languageCode) {
    return safeCall(() async {
      final jsonString = await rootBundle.loadString(AssetsManager.aboutUs);
      final decoded = jsonDecode(jsonString) as Map<String, dynamic>;
      final about = decoded[AppConstants.aboutApp] as List<dynamic>;
      return about.map((e) =>
          AboutUsModel.
          fromJson(e as Map<String, dynamic>,
              languageCode)).toList();
    });
  }

}