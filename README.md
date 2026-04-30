# play-firebase

A minimal Flutter harness for manual QA of Firebase Cloud Messaging, Firebase In-App Messaging, and Google Play Games Services on Android.

## Setup Instructions

### Firebase Setup
1. Copy `android/app/google-services.json.example` to `android/app/google-services.json`.
2. Replace the contents with your actual Firebase project configuration for the Android app ID `com.bgo.play_firebase_harness`.

### Play Games Setup
1. You must create an app in Google Play Console with Google Play Games Services enabled.
2. Link the Android app ID (`com.bgo.play_firebase_harness`) to the Play Console and provide the SHA-1 of the keystore you use to build the app.
3. Copy `android/app/src/main/res/values/strings.xml.example` to `android/app/src/main/res/values/strings.xml`.
4. Update the `app_id` in `strings.xml` with your 12-digit Google Play Games Services Project ID.

## Running the App

To run the app, you need to provide compile-time constants for the Google Play Games leaderboard and achievement IDs. Use the `--dart-define` flags.

```bash
flutter run \
  --dart-define=LEADERBOARD_ID=CgkIxxxxxx_EAIQAQ \
  --dart-define=ACHIEVEMENT_ID=CgkIxxxxxx_EAIQAg
```

## Tester Notes
- **FCM**: The app subscribes to topics and listens for foreground messages. To test background push, put the app in the background and send a message from the Firebase Console.
- **In-App Messaging**: Requires the device ID from the logcat or Firebase Console to trigger tests, or wait for Firebase's periodic sync. The app provides a button to trigger the IAM event log manually.
- **Play Games**: You must configure testers in the Google Play Console if the app is unpublished.
