import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreDatabase {
  // Current logged-in user
  User? user = FirebaseAuth.instance.currentUser;

  // Get collection of feedback from Firebase
  final CollectionReference posts = FirebaseFirestore.instance.collection('Posts');

  // Expanded list of inappropriate words
  final List<String> inappropriateWords = [
    'bad', 'useless', 'hate', 'offensive', 'trash', 
    // Add more inappropriate words as needed
  ];

  // Check for inappropriate language
  bool containsInappropriateLanguage(String message) {
    return inappropriateWords.any((word) => 
      message.toLowerCase().contains(word.toLowerCase()));
  }

  // Post a message
  Future<void> addPost(String message) {
    return posts.add({
      'UserEmail': user!.email,
      'PostMessage': message,
      'TimeStamp': Timestamp.now(),
    });
  }

  // Log inappropriate post
  Future<void> logInappropriatePost(String message, String userEmail) {
    return FirebaseFirestore.instance.collection('InappropriatePosts').add({
      'UserEmail': userEmail,
      'PostMessage': message,
      'TimeStamp': Timestamp.now(),
      'Status': 'Pending Review'
    });
  }

  // Disable user account
  Future<void> disableUserAccount(String userEmail) async {
    try {
      // Get user document
      QuerySnapshot userQuery = await FirebaseFirestore.instance
        .collection('users')
        .where('email', isEqualTo: userEmail)
        .limit(1)
        .get();

      if (userQuery.docs.isNotEmpty) {
        // Update user document to mark as disabled
        await userQuery.docs.first.reference.update({
          'accountStatus': 'disabled',
          'disabledTimestamp': Timestamp.now()
        });
      }

      // Add a request for account reactivation
      await FirebaseFirestore.instance.collection('AccountReactivationRequests').add({
        'UserEmail': userEmail,
        'RequestTimestamp': Timestamp.now(),
        'Status': 'Pending'
      });
    } catch (e) {
      print("Error disabling user account: $e");
    }
  }

  // Read posts from database
  Stream<QuerySnapshot> getPostsStream() {
    final postsStream = FirebaseFirestore.instance
      .collection('Posts')
      .orderBy('TimeStamp', descending: true)
      .snapshots();

    return postsStream;
  }
}