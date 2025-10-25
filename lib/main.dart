import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';

import 'app/routes/app_pages.dart';
import 'app/services/auth_service.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    // Firebase app already exists, continue
    print('Firebase app already initialized: $e');
  }
  // register services
  Get.put(AuthService());

  runApp(
    GetMaterialApp(
      title: "Sistem Administrasi SMAN 1 DONGGO",
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
    ),
  );
}
