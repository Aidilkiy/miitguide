// Import Firebase Admin SDK
const admin = require('firebase-admin');

// Path to the service account key file (replace with the actual path on your machine)
// const serviceAccount = require('C:/Users/aidil/Desktop/miitguide/firebase-admin-script/serviceAccountKey.json');  // <-- Update this line
const serviceAccount = require('firebase-admin-script/serviceAccountKey.json');  // <-- Update this line

// Initialize Firebase Admin SDK with the service account
admin.initializeApp({
  credential: admin.credential.cert(serviceAccount),
});

// Initialize Firestore
const db = admin.firestore();

// Function to set the admin role
const setAdminRole = async (email) => {
  try {
    // Fetch the user by their email from Firebase Authentication
    const user = await admin.auth().getUserByEmail(email);
    const userRef = db.collection('users').doc(user.uid);  // Get reference to the user's document

    // Log the document path
    console.log(`Updating document for user: ${email} at path: users/${user.uid}`);

    // Get the document from Firestore
    const doc = await userRef.get();

    // Check if the document exists
    if (!doc.exists) {
      // If the document doesn't exist, create a new document with admin: true
      console.log(`User document for ${email} does not exist. Creating document.`);
      await userRef.set({
        admin: true
      });
    } else {
      // If the document exists, update the document with admin: true
      console.log(`User document for ${email} exists. Updating with admin role.`);
      await userRef.set({
        admin: true
      }, { merge: true });  // Use merge to only update the admin field, not overwrite existing data
    }

    console.log(`Admin role granted to ${email}`);
  } catch (error) {
    console.error("Error granting admin role:", error);
  }
};

// Call the function with the desired email to grant admin role
setAdminRole('aidilkiy21@gmail.com');
