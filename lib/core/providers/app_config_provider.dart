import 'package:flutter/cupertino.dart';
import 'package:injectable/injectable.dart';
@singleton
class AppConfigProvider extends ChangeNotifier{
  String selectedLocal='en';
  bool isEnglish()=>selectedLocal=='en';
  Future<void>changeLocalization(String currentLanguage)async{
    if(selectedLocal==currentLanguage)return;
    currentLanguage=selectedLocal;
    notifyListeners();

  }
  void getLanguage(){

  }
}