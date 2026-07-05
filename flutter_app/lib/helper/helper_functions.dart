import 'package:flutter/material.dart';

// Display a message to the user in an AlertDialog
void displayMessageToUser(String message, BuildContext context) {
  // Check if the widget is still mounted before showing the dialog
  if (context.mounted) {
    showDialog(
      context: context,
      barrierDismissible: true, // Allow dismissing by tapping outside
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            message,
            style: const TextStyle(color: Colors.black), // Ensure text is black
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: const Text(
                'OK',
                style: TextStyle(color: Colors.black), // Ensure button text is black
              ),
            ),
          ],
        );
      },
    );
  }
}
