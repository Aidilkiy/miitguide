import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ARPage extends StatelessWidget {
  const ARPage({super.key});

  Future<void> _launchUnityApp() async {
    try {
      const String unityPackageName = 'com.unity3d.player';
      
      final Uri uri = Uri.parse('package:$unityPackageName');
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri);
      } else {
        // Handle case where Unity app is not installed
        print('Unity AR app not found');
      }
    } catch (e) {
      print('Error launching Unity app: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Augmented Reality"),
        backgroundColor: Colors.deepPurple,
        elevation: 0,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: _launchUnityApp,
          child: Text('Open AR App'),
        ),
      ),
    );
  }
}