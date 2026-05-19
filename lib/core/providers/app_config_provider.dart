import 'package:flowerecommeric/core/constants/app_constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
@singleton
class AppConfigProvider extends ChangeNotifier{
  SharedPreferences sharedPreferences;
   AppConfigProvider(this.sharedPreferences);
  String selectedLocal='en';
  bool isEnglish()=>selectedLocal=='en';
  Future<void>changeLocalization(String currentLanguage)async{
    if(selectedLocal==currentLanguage)return;
    selectedLocal=currentLanguage;
   await sharedPreferences.setString(AppConstants.localKey, selectedLocal);
    notifyListeners();

  }
  Future<void> getLanguage()async{
final currentLocal=
sharedPreferences.getString(AppConstants.localKey)??AppConstants.enLocal;
selectedLocal=currentLocal;
  }
}