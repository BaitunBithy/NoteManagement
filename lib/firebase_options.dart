// File-based options to support unit tests and `flutter run`.
//
// Generated-equivalent of what `flutterfire configure` would produce.
// Edit the values below by pasting the web config from the Firebase console:
//   Project settings -> General -> Your apps -> Web app -> SDK setup and config.
//
// Paste each value (apiKey, authDomain, projectId, storageBucket,
// messagingSenderId, appId, measurementId) into the matching field below.
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    return web;
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'YOUR_WEB_API_KEY',
    authDomain: 'YOUR_PROJECT_ID.firebaseapp.com',
    projectId: 'YOUR_PROJECT_ID',
    storageBucket: 'YOUR_PROJECT_ID.appspot.com',
    messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
    appId: 'YOUR_WEB_APP_ID',
    measurementId: 'YOUR_MEASUREMENT_ID',
  );
}
