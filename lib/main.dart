import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';
import 'package:servio/pages/home_page.dart';
import 'package:servio/pages/login_page.dart';
import 'package:servio/pages/register_page.dart';
import 'package:servio/pages/service_page.dart';
import 'routes.dart';
import 'app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const ServioApp());
}

class ServioApp extends StatelessWidget {
  const ServioApp({super.key});

  @override
  Widget build(BuildContext context) {
    final signedIn = FirebaseAuth.instance.currentUser != null;

    return MaterialApp(
      title: 'Servio',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      initialRoute: signedIn ? AppRoutes.services : AppRoutes.home,
      routes: {
        AppRoutes.home: (context) => const HomePage(),
        AppRoutes.register: (context) => const RegisterPage(),
        AppRoutes.login: (context) => const LoginPage(),
        AppRoutes.services: (context) => const ServicePage(),
      },
    );
  }
}