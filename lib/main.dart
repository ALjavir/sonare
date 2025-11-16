import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sonare/features/local_features/splashScreen/page/splashs_main_page.dart';
import 'package:sonare/network/firebase/initialize_firebase.dart';
import 'package:get_storage/get_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  await initializeFirebase();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(home: SplashsMainPage());
  }
}
