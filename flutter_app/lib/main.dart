import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:miitguide/admin/admin_edit_facilities_page.dart';
import 'package:miitguide/admin/admin_edit_lecturer_page.dart';
import 'package:miitguide/admin/admin_edit_news_and_event_page.dart';
import 'package:miitguide/admin/admin_login_page.dart';
import 'package:miitguide/auth/auth.dart';
import 'package:miitguide/auth/login_or_register.dart';
import 'package:miitguide/pages/augmented_reality_page.dart';
import 'package:miitguide/pages/directory_of_expertise.dart';
import 'package:miitguide/pages/facilities_page.dart';
import 'package:miitguide/pages/forgot_password_page.dart';
import 'package:miitguide/pages/home_page.dart';
import 'package:miitguide/pages/news_and_event.dart';
import 'package:miitguide/pages/profile_page.dart';
import 'package:miitguide/services/firebase_messaging_service.dart';
import 'package:miitguide/theme/dark_mode.dart';
import 'package:miitguide/theme/light_mode.dart';
import 'firebase_options.dart';




Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  debugPrint(message.data.toString());
  debugPrint(message.notification!.title);
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    print('Starting app initialization...');
    // Initialize Firebase
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    await PushNotificationService().setupInteractedMessage();
    await PushNotificationService().requestPermissions(false);
    // Initialize Firestore or other required services
    // await listenToNewsUpdates();

    print('Firebase initialized successfully');
  } catch (e) {
    print('Error during initialization: $e');
  }

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      navigatorKey: navigatorKey,
      home: const AuthPage(), 
      theme: lightMode,
      darkTheme: darkMode,
      routes: {
        'login_register_page': (context) => const LoginOrRegister(),
        'home_page': (context) => HomePage(),
        'profile_page': (context) => ProfilePage(),
        'directory_page': (context) => const DirectoryPage(),
        'news_page': (context) => NewsPage(),
        'facilities_page': (context) => FacilitiesPage(),
        'ar_page': (context) => const ARPage(),
        'forgot_password_page': (context) => const ForgotPasswordPage(),
        'admin_login_page': (context) => const AdminLoginPage(),
        'admin_edit_news_and_event_page': (context) => const AdminEditNewsPage(),
        'admin_edit_facilities_page': (context) => const AdminEditFacilitiesPage(),
        'admin_edit_lecturer_page': (context) => AdminEditLecturerPage()
      },
      builder: (context, child) {
        return child!;
      },
    );
  }
}

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
