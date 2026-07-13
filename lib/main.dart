import 'package:advance_flutter_getx/bindigs/app_binding.dart';
import 'package:advance_flutter_getx/routes/app_routes.dart';
import 'package:advance_flutter_getx/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      getPages: AppRoutes.routes,
      initialRoute: Routes.homeRoute,
      initialBinding: AppBinding(),
    );
  }
}
