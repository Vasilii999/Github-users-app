import 'package:github_users_list_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'presentation/application/application.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initModules();

  //только портрет
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  //локализация
  runApp(EasyLocalization(
    supportedLocales: [
      Locale('en'),
      Locale('ru'),
    ],
    path: 'assets/translations',
    fallbackLocale: const Locale('en'),
    child: const Application(),

  ));
}

Future<void> initModules() async {
  await EasyLocalization.ensureInitialized();
}
