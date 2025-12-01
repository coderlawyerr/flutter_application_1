import 'package:flutter/material.dart';
import 'package:flutter_application_1/const/route.dart';
import 'package:flutter_application_1/firebase_options.dart';
import 'package:flutter_application_1/model/onboarding/splash.dart';

import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateRoute: AppRoutes.generateRoute,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto', // tüm uygulamada geçerli olur
      ),
      home: SplashScreen(),
    );
  }
}
