import 'package:connect/controller/auth_controller.dart';
import 'package:connect/firebase_options.dart';
import 'package:connect/routes/app_page.dart';
import 'package:connect/themes/app_theme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: "Connect",
      theme: AppTheme.lightTheme,
      initialRoute: AppPage.initial,
      getPages: AppPage.routes,
      initialBinding: BindingsBuilder(() {
        Get.put(AuthController(), permanent: true);
      }),
      debugShowCheckedModeBanner: false,
    );
  }
}
