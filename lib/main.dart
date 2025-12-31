import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sonare/feature/auth/page/Splash_page.dart';
import 'package:get_storage/get_storage.dart';
import 'package:sonare/firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of the application.

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(color: Colors.white, home: SpleshS());
  }
}
