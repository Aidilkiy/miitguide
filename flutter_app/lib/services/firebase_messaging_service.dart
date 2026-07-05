// ignore_for_file: no_leading_underscores_for_local_identifiers, avoid_print

// coverage:ignore-start
import 'dart:io';

import 'package:app_settings/app_settings.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:miitguide/main.dart';

class PushNotificationService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

  Future<void> setupInteractedMessage() async {
    // Get and save FCM token
    await setupToken();

    // Listen to messages
    // Listen for notification tap events when the app is already open
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) async {
      _handleNotificationTap(message);
    });

    // Enable notifications for iOS
    enableIOSNotifications();

    // Register notification listeners
    await registerNotificationListeners();

    // Check if the app was opened from a terminated state
    FirebaseMessaging.instance.getInitialMessage().then((message) async {
      _handleNotificationTap(message ?? const RemoteMessage());
    });
  }

  // Modify the registerNotificationListeners method to check login status
  Future<void> registerNotificationListeners() async {
    final _firebaseMessaging = FirebaseMessaging.instance;
    // Get the device token
    _firebaseMessaging.getToken().then((token) {
      print(
        "FCM : $token",
      );
    });

    // Create the notification channel for Android
    final AndroidNotificationChannel channel = androidNotificationChannel();
    final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
        FlutterLocalNotificationsPlugin();
    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);

    // Initialize the local notification plugin
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const DarwinInitializationSettings iOSSettings =
        DarwinInitializationSettings(
      requestSoundPermission: false,
      requestBadgePermission: false,
      requestAlertPermission: false,
    );
    const InitializationSettings initSettings =
        InitializationSettings(android: androidSettings, iOS: iOSSettings);
    ////go to notification screen by tap when app is in foreground
    flutterLocalNotificationsPlugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (NotificationResponse details) async {},
    );

    // onMessage is called when the app is in foreground and a notification is received
    FirebaseMessaging.onMessage.listen((RemoteMessage? message) async {
      _handleNotificationTap(message ?? const RemoteMessage());

      final RemoteNotification? notification = message?.notification;
      final AndroidNotification? android = message?.notification?.android;
      // If `onMessage` is triggered with a notification, construct our own
      // local notification to show to users using the created channel.
      if (notification != null) {
        flutterLocalNotificationsPlugin.show(
            notification.hashCode,
            notification.title,
            notification.body,
            NotificationDetails(
              android: AndroidNotificationDetails(
                channel.id,
                channel.name,
                importance: Importance.max,
                priority: Priority.high,
                channelDescription: channel.description,
                icon: android?.smallIcon,
              ),
            ),
            payload: "Notification");
      }
    });
  }

  void _handleNotificationTap(RemoteMessage message) {
    if (message.data['newsId'] != null) {
      navigatorKey.currentState?.pushNamed(
        'news_page',
        arguments: message.data['newsId'],
      );
    }
    print('Handling notification tap with payload: $message');
  }

  Future<void> enableIOSNotifications() async {
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
      alert: true, // Required to display a heads up notification
      badge: true,
      sound: true,
    );
  }

  AndroidNotificationChannel androidNotificationChannel() =>
      const AndroidNotificationChannel(
        'high_importance_channel', // id
        'High Importance Notifications', // title
        description:
            'This channel is used for important notifications.', // description
        importance: Importance.max,
      );

  FirebaseMessaging getFirebaseMessagingInstance() {
    return FirebaseMessaging.instance;
  }

  Future<bool> hasPermissions() async {
    var instance = getFirebaseMessagingInstance();
    var settings = await instance.getNotificationSettings();
    var isSupported = await instance.isSupported();
    return isSupported &&
        settings.authorizationStatus == AuthorizationStatus.authorized;
  }

  Future<NotificationSettings> requestPermissions(bool force) async {
    var settings = await getFirebaseMessagingInstance().requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );
    var hasPermissions = [
      AuthorizationStatus.authorized,
      AuthorizationStatus.provisional,
    ].contains(settings.authorizationStatus);
    if (!hasPermissions && force) {
      AppSettings.openAppSettings(type: AppSettingsType.notification);
    }
    return settings;
  }

  Future<void> setupToken() async {
    try {
      print('Setting up FCM token...');
      String? token = await _firebaseMessaging.getToken();
      print('FCM Token received: ${token ?? 'null'}');

      if (token != null) {
        await _saveTokenToFirestore(token);
      } else {
        print('Warning: FCM token is null');
      }

      // Listen to token refresh
      _firebaseMessaging.onTokenRefresh.listen((newToken) async {
        print('FCM Token refreshed: $newToken');
        await _saveTokenToFirestore(newToken);
      });
    } catch (e) {
      print('Error in _setupToken: $e');
    }
  }

  Future<void> _saveTokenToFirestore(String token) async {
    try {
      print('Attempting to save token to Firestore...');
      final user = FirebaseAuth.instance.currentUser;
      print('Current user: ${user?.uid ?? 'null'}');

      if (user != null) {
        final tokenData = {
          'token': token,
          'updatedAt': FieldValue.serverTimestamp(),
          'platform': _getPlatform(),
          'userId': user.uid,
          'email': user.email,
        };

        print('Saving token data: $tokenData');

        await _firestore.collection('user_tokens').doc(user.uid).set(tokenData);

        print('Token successfully saved to Firestore');

        // Verify the save
        final savedDoc =
            await _firestore.collection('user_tokens').doc(user.uid).get();

        print('Verification - Saved document exists: ${savedDoc.exists}');
        if (savedDoc.exists) {
          print('Saved data: ${savedDoc.data()}');
        }
      } else {
        print('Cannot save token: No user is currently logged in');
      }
    } catch (e, stackTrace) {
      print('Error saving token to Firestore: $e');
      print('Stack trace: $stackTrace');
    }
  }

  String _getPlatform() {
    if (Platform.isAndroid) {
      return 'android';
    } else if (Platform.isIOS) {
      return 'ios';
    } else {
      return 'unknown';
    }
  }
}
// coverage:ignore-end