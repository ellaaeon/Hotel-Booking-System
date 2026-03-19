import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/hotel_list_page.dart';
import 'screens/auth_hotel_list_page.dart';
import 'screens/login_page.dart';
import 'screens/register_page.dart';
import 'screens/reset_password_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    if (kIsWeb) {
      await Firebase.initializeApp(
        options: const FirebaseOptions(
          apiKey: "AIzaSyAeLQwNTsDxZ8655Ph-zUMp9HCyhdcwa38",
          authDomain: "backpackers-6fd6a.firebaseapp.com",
          projectId: "backpackers-6fd6a",
          storageBucket: "backpackers-6fd6a.firebasestorage.app",
          messagingSenderId: "116851468416",
          appId: "1:116851468416:web:e959bae2ddc13735d85e65",
        ), 
      );
    } else {
      await Firebase.initializeApp();
    }
  } catch (e) {
    debugPrint("Firebase initialization failed: $e");
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final ValueNotifier<bool> isLoggedIn = ValueNotifier<bool>(false);

    return ValueListenableBuilder<bool>(
      valueListenable: isLoggedIn,
      builder: (context, loggedIn, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Hotel Booking App',
          theme: ThemeData(
            primarySwatch: Colors.blue,
          ),
          initialRoute: loggedIn ? '/auth-home' : '/home',
          routes: {
            '/home': (context) => HotelListPage(
                  onLoginRequired: () => Navigator.pushNamed(context, '/login'),
                ),
            '/auth-home': (context) => const AuthHotelListPage(),
            '/login': (context) => LoginPage(
                  onLoginSuccess: () {
                    isLoggedIn.value = true;
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      '/auth-home',
                      (route) => false,
                    );  
                  },
                ),
            '/register': (context) => const RegisterPage(),
            '/reset-password': (context) => const ResetPasswordPage(),
          },
        );
      },
    );
  }
}
