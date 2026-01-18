import 'package:app_2_ssim_wallet/theme_perso.dart';
import 'package:app_2_ssim_wallet/utils/routeur.dart';
import 'package:app_2_ssim_wallet/views/page_accueil.dart';
import 'package:flutter/material.dart';
import 'package/flutter_localizations/flutter_localizations.dart';

void main(){
  runApp(MonApplication());

}
class MonApplication extends StatelessWidget {
  
  const MonApplication({super.key});

@override
build(BuildContext context) {
  return MaterialApp(
    initialRoute: Routeur.routeInitiale,
    routes: Routeur.routes,
    locale: Locale('fr', 'FR'),
    supportedLocales: [Locale('fr', 'FR'), Locale('en', 'US')],
    localizationsDelegates: [
      GlobalMaterialLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,

    ],
    debugShowCheckedModeBanner: false,
    theme: ThemePerso.modeClair,
    darkTheme: ThemePerso.modeSombre,
    themeMode: ThemePerso.light,
    onUnknownRoute: (settings)=>
      MaterialPageRoute(builder: (context)=> PageAccueil()),
  );
}
}