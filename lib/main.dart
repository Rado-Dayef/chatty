import 'package:chatty/constants/strings.dart';
import 'package:chatty/firebase_options.dart';
import 'package:chatty/views/screens/chat_screen.dart';
import 'package:chatty/views/screens/forgot_password_screen.dart';
import 'package:chatty/views/screens/home_screen.dart';
import 'package:chatty/views/screens/sign_in_screen.dart';
import 'package:chatty/views/screens/sign_up_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    FirebaseAuth firebaseAuth = FirebaseAuth.instance;
    return MaterialApp(
      title: AppStrings.appName,
      routes: {
        AppStrings.homeRoute: (context) => HomeScreen(),
        AppStrings.chatRoute: (context) => ChatScreen(),
        AppStrings.signInRoute: (context) => SignInScreen(),
        AppStrings.signUpRoute: (context) => SignUpScreen(),
        AppStrings.forgotPasswordRoute: (context) => ForgotPasswordScreen(),
      },
      initialRoute: firebaseAuth.currentUser != null && firebaseAuth.currentUser!.emailVerified ? AppStrings.homeRoute : AppStrings.signInRoute,
    );
  }
}
