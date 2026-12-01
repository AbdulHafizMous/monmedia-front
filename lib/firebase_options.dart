// PLACEHOLDER Monmedia — A_REMPLACER.
//
// Ce fichier est normalement généré par la FlutterFire CLI pour VOTRE projet
// Firebase Monmedia. Depuis la racine du projet mobile :
//
//   dart pub global activate flutterfire_cli
//   flutterfire configure --project=<votre-projet-firebase> \
//       --android-package-name=com.maxafrica.monmedia \
//       --ios-bundle-id=com.maxafrica.monmedia
//
// La commande réécrit ce fichier, android/app/google-services.json et
// ios/Runner/GoogleService-Info.plist. Voir LISEZMOI_MONMEDIA_MOBILE.md.
// ignore_for_file: type=lint
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
      case TargetPlatform.macOS:
        return ios;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'A_REMPLACER_API_KEY',
    appId: 'A_REMPLACER_APP_ID_WEB',
    messagingSenderId: 'A_REMPLACER_SENDER_ID',
    projectId: 'A_REMPLACER_PROJECT_ID',
    authDomain: 'A_REMPLACER_PROJECT_ID.firebaseapp.com',
    storageBucket: 'A_REMPLACER_PROJECT_ID.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyC8fUM4qgdWQN-Taot2gO3nd5lrz3twz98',
    appId: '1:420797591868:android:4fe67f261dde78f6132e39',
    messagingSenderId: '420797591868',
    projectId: 'monmedia-vf',
    storageBucket: 'monmedia-vf.firebasestorage.app',
  );
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyAjPWLfqX5PngzRgl4Amq4ryHZzcQ-aiQo',
    appId: '1:420797591868:ios:82baa9c455baa172132e39',
    messagingSenderId: '420797591868',
    projectId: 'monmedia-vf',
    storageBucket: 'monmedia-vf.firebasestorage.app',
    iosBundleId: 'com.maxafrica.monmedia',
  );
}
