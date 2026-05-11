// lib/features/about/data/models/about_style_model.dart

import 'package:flowerecommeric/core/constants/app_constants.dart';

import '../../../domain/entity/about_us/about_style.dart';

// class AboutStyleModel extends AboutStyle {
//   const AboutStyleModel({
//     required super.fontSize,
//     required super.isBold,
//     required super.color,
//     required super.isRtl,
//   });
//
//   factory AboutStyleModel.fromJson(
//       Map<String, dynamic> json,
//       String languageCode,
//       ) {
//     // الـ style أحياناً nested { title: {}, content: {} }
//     // فناخد الـ content style لو موجود
//     final Map<String, dynamic> resolved = json.containsKey('content')
//         ? Map<String, dynamic>.from(json['content'] as Map)
//         : Map<String, dynamic>.from(json);
//
//     final textAlignRaw = resolved['textAlign'];
//     String textAlign = 'left';
//     if (textAlignRaw is Map) {
//       textAlign = textAlignRaw[languageCode]?.toString() ?? 'left';
//     }
//
//     return AboutStyleModel(
//       fontSize: (resolved['fontSize'] as num?)?.toDouble() ?? 16,
//       isBold: resolved['fontWeight']?.toString() == 'bold',
//       color: resolved['color']?.toString() ?? '#333333',
//       isRtl: textAlign == 'right',
//     );
//   }
// }
class AboutUsStyleModel extends AboutStyle{
  AboutUsStyleModel({required super.fontSize,
    required super.isBold,
    required super.color,
    required super.isRtl});
 factory AboutUsStyleModel.fromJson(
      Map<String,dynamic>json,
      String languageCode
      ){
   final Map<String,dynamic> resolved=json.containsKey(AppConstants.content)?
       Map<String,dynamic>.from(json[AppConstants.content]as Map):
   Map<String,dynamic>.from(json);
   final textAlignRow=resolved[AppConstants.textAlign];
   String textAlign=AppConstants.left;
   if(textAlignRow is Map){
     textAlign=textAlignRow[languageCode]?.toString()??AppConstants.left;;
   }
    return
      AboutUsStyleModel(fontSize: (resolved[AppConstants.fontSize] as num?)?.toDouble()??16.0,
          isBold: resolved[AppConstants.fontWeight]?.toString()==AppConstants.bold,
          color: resolved[AppConstants.color]?.toString()?? '#333333',
          isRtl: textAlign==AppConstants.right);
  }
 }