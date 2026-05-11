// lib/features/about/data/models/about_section_model.dart

import 'package:flowerecommeric/features/profile/domain/entity/about_us/about_section.dart';

import '../../../../../core/constants/app_constants.dart';
import 'about_us_style_model.dart';



class AboutUsModel extends AboutSection{
  AboutUsModel({required super.sectionKey,
    required super.style,
    super.title,super.singleContent,super.listContent});

factory AboutUsModel.fromJson(
    Map<String,dynamic>json,
    String languageCode,

    ){
  String? title;
  final rawTitle=json[AppConstants.title];
  if(rawTitle is Map){
    title=rawTitle[languageCode]?.toString();
  }

  String? singleContent;
  List<String>?listContent;
  final rawContent=json[AppConstants.content];
  if(rawContent is Map){
    final localized=rawContent[languageCode];
    if(localized is List){
      listContent=List<String>.from(localized);
    }else if(localized is String){
      singleContent=localized;
    }
  }
  final rawStyle=Map<String,dynamic>.from(json[AppConstants.style] as Map? ??{}) ;
  final style=AboutUsStyleModel.fromJson(rawStyle, languageCode);
return AboutUsModel(
    title: title,
    sectionKey:json[AppConstants.section],
    singleContent: singleContent,
    listContent: listContent,
    style: style);
}
}