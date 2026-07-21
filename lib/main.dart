import 'package:app_mvvm_ingc_esmt/app_state.dart';
import 'package:app_mvvm_ingc_esmt/utils/routeur.dart';
import 'package:app_mvvm_ingc_esmt/utils/theme_perso.dart';
import 'package:app_mvvm_ingc_esmt/views/page_accueil.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => AppState(),
      child: const MonApplication(),
    ),
  );
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    print("Construction de l'application");

    context.watch<AppState>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: Routeur.routeInitiale,
      routes: Routeur.routes,
      onUnknownRoute: (settings) =>
          MaterialPageRoute(builder: (context) => PageAccueil()),
      locale: const Locale('fr', 'FR'),
      supportedLocales: const [
        Locale('fr', 'FR'),
        Locale('en', 'US'),
      ],
      localizationsDelegates: [
        GlobalWidgetsLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemePerso.modeClair,
      darkTheme: ThemePerso.modeSombre,

      themeMode: AppState().themeChoisi ?? ThemeMode.system,
    );
  }
}

