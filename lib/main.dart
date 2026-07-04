import 'package:civic_voice/core/theme/app_theme.dart';
import 'package:civic_voice/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

void main() async {
  await GetStorage.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'civic voice',
      theme: MyAppTheme.whiteTheme,
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      darkTheme: MyAppTheme.darkTheme,
      initialRoute: MyAppPages.getInitialRoute,
      getPages: MyAppPages.routes,
    );
  }
}