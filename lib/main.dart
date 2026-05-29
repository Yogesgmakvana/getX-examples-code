import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:getx_operations/languages.dart';
import 'package:getx_operations/screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      locale: Locale('en','US'),
      fallbackLocale: Locale('en','US'),//by default language
      title: 'Flutter Demo',
      translations: Languages(),
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: "/homeScreen",
      getPages: [
        GetPage(name: "/homeScreen", page:()=>HOmeScreen()),
      ],
      home: HOmeScreen(),
    );
  }
}









