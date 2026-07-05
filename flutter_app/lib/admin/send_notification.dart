import 'dart:convert';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:googleapis_auth/auth_io.dart';

/// For obtaining Firebase Admin Access Token
class NotificationAccessToken {
  static String? _token;

  static Future<String?> get getToken async =>
      _token ?? await _getAccessToken();

  static Future<String?> _getAccessToken() async {
    try {
      const fMessagingScope =
          'https://www.googleapis.com/auth/firebase.messaging';

      final jsonString =
          await rootBundle.loadString("assets/serviceAccountKey.json");
      final serviceAccountCredentials = ServiceAccountCredentials.fromJson(
        json.decode(jsonString),
      );

      final client = await clientViaServiceAccount(
        serviceAccountCredentials,
        [fMessagingScope],
      );

      _token = client.credentials.accessToken.data;
      return _token;
    } catch (e) {
      debugPrint("Error obtaining token: $e");
      return null;
    }
  }
}

Future<void> sendNewsNotification(
    Map<String, dynamic> newsData, String newsId) async {
  try {
    debugPrint('Starting to send notification...');

    // Fetch user tokens from Firestore
    debugPrint('Fetching user tokens from Firestore...');
    final tokensSnapshot =
        await FirebaseFirestore.instance.collection("user_tokens").get();
    final tokens = tokensSnapshot.docs
        .map((doc) => doc.data()['token'] as String?)
        .where((token) => token != null)
        .toSet()
        .toList(); // Remove duplicates

    debugPrint('Fetched unique tokens: $tokens');

    if (tokens.isEmpty) {
      debugPrint("No tokens available");
      return;
    }

    // Notification content
    final notification = {
      "title": "New ${newsData['category'].toUpperCase()} Update",
      "body": newsData['description'],
    };

    debugPrint('Notification content: $notification');

    // Firebase Project ID
    const projectID = 'miitguide-81f54';

    // Get Firebase Admin token
    debugPrint('Getting Firebase Admin token...');
    final bearerToken = await NotificationAccessToken.getToken;

    if (bearerToken == null) {
      debugPrint("Bearer token is null");
      return;
    }

    debugPrint('Bearer token fetched successfully');

    // Send notifications to each token
    for (final token in tokens) {
      final body = {
        "message": {
          "notification": notification,
          "data": {
            "newsId": newsId,
            "category": newsData['category'],
            "click_action": "FLUTTER_NOTIFICATION_CLICK",
          },
          "token": token, // Single token per request
        }
      };

      debugPrint('Sending notification to token: $token');

      final response = await http.post(
        Uri.parse(
            'https://fcm.googleapis.com/v1/projects/$projectID/messages:send'),
        headers: {
          HttpHeaders.contentTypeHeader: 'application/json',
          HttpHeaders.authorizationHeader: 'Bearer $bearerToken',
        },
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        debugPrint(
            "Notification sent successfully to $token: ${response.body}");
      } else {
        debugPrint(
            "Error sending notification to $token: ${response.statusCode} ${response.body}");
      }
    }

    debugPrint('Notification sending process completed.');
  } catch (e) {
    debugPrint("Error sending notification: $e");
  }
}
