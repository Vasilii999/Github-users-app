import 'package:github_users_list_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:github_users_list_app/presentation/pages/splash_screen/splash_screen.dart';


class Application extends StatefulWidget {
  const Application({super.key});

  @override
  State<Application> createState() => _ApplicationState();
}

class _ApplicationState extends State<Application> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      title: 'Flutter Demo',
      theme: whiteTheme,
      themeMode: ThemeMode.light,
      home: const SplashScreen(),
    );
  }
}