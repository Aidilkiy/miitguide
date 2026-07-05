const {onRequest, onCall} = require("firebase-functions/v2/https");
const {onDocumentCreated} = require("firebase-functions/v2/firestore");
const {setGlobalOptions} = require("firebase-functions/v2");
const admin = require("firebase-admin");
const functions = require('firebase-functions');

// Set global options
setGlobalOptions({
    region: 'asia-southeast1', // Change to your preferred region
    maxInstances: 10
});

admin.initializeApp();

// Cloud Function to send notifications when a new news item is created
exports.sendNewsNotification = onDocumentCreated("news/{newsId}", async (event) => {
    const newsData = event.data.data();
    
    try {
        const tokensSnapshot = await admin.firestore()
            .collection("user_tokens")
            .get();
        
        const tokens = tokensSnapshot.docs
            .map(doc => doc.data().token)
            .filter(token => token != null);
        
        if (tokens.length === 0) {
            console.log("No tokens available");
            return;
        }
        
        const notification = {
            title: `New ${newsData.category.toUpperCase()} Update`,
            body: newsData.description
        };
        
        const message = {
            notification,
            data: {
                newsId: event.params.newsId,
                category: newsData.category,
                click_action: "FLUTTER_NOTIFICATION_CLICK"
            },
            android: {
                notification: {
                    channelId: "high_importance_channel",
                    priority: "high",
                    sound: "default"
                }
            },
            apns: {
                payload: {
                    aps: {
                        contentAvailable: true,
                        sound: "default",
                        badge: 1
                    }
                }
            }
        };

        // Send notifications in batches of 500
        while (tokens.length) {
            const batch = tokens.splice(0, 500);
            try {
                const response = await admin.messaging().sendMulticast({
                    ...message,
                    tokens: batch
                });
                console.log("Notification batch sent:", {
                    success: response.successCount,
                    failure: response.failureCount
                });
            } catch (error) {
                console.error("Error sending notification batch:", error);
            }
        }
    } catch (error) {
        console.error("Error sending notifications:", error);
    }
});