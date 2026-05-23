import 'package:device_preview/device_preview.dart';
import 'package:flowerecommeric/core/di/di.dart';
import 'package:flowerecommeric/core/providers/app_config_provider.dart';
import 'package:flowerecommeric/core/route_manage/app_routes.dart';
import 'package:flowerecommeric/core/route_manage/routes.dart';
import 'package:flowerecommeric/core/theme/app_theme.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:flutter_windowmanager/flutter_windowmanager.dart';
void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
FlutterWindowManager.addFlags
  (FlutterWindowManager.FLAG_SECURE);
  await configureDependencies();
  await getIt<AppConfigProvider>().getLanguage();
  runApp(
      DevicePreview(
          builder: (_)=>
          ChangeNotifierProvider.value(
              value: getIt<AppConfigProvider>(),
              child:  Flowery())
      )
  );
}

class Flowery extends StatelessWidget {
   Flowery({super.key});
late AppConfigProvider appConfigProvider;
  @override
  Widget build(BuildContext context) {
appConfigProvider=Provider.of(context);
    return MaterialApp(

      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.login,
      theme: AppTheme.lightTheme,
      onGenerateRoute: Routes.onGenerate,
      locale:  Locale(appConfigProvider.selectedLocal),
      localizationsDelegates:
      AppLocalizations.localizationsDelegates,
      supportedLocales:
      AppLocalizations.supportedLocales,
    );


  }
}
//Certificate	28aa151ae5696415e903208712eb9da1cfdfc4abfff93224f53c10b580989d67
// Public Key	aacfe5cbf359b3604b95ba8bd43eecb0682f28ec0282449e8c67980e36225886