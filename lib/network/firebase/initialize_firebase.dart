import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sonare/features/golobal_features/widget/error/error_snackbar.dart';
import 'package:sonare/firebase_options.dart';
import 'package:sonare/theme/style/icon.dart';

Future<void> initializeFirebase() async {
  try {
    WidgetsFlutterBinding.ensureInitialized();

    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    if (kDebugMode) {
      debugPrint('✅ Firebase successfully initialized');
    }
  } catch (e) {
    debugPrint('❌ Firebase initialization failed: $e');
    Builder(
      builder: (context) {
        errorSnackBar(
          context,
          title: 'Sorry',
          e: e,
          iconName: IconStyle.worningIcon(),
          color1: Colors.red,
          color2: Colors.white,
        );
        return const SizedBox.shrink();
      },
    );

    rethrow;
  }
}
