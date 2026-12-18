// Firebase settings for project arabic-learning-be10c (web and Android),
// written by hand from the Firebase console in the same shape as
// `flutterfire configure` output. These keys identify the app; access is
// guarded by firestore.rules, not by keeping them secret.

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    return switch (defaultTargetPlatform) {
      TargetPlatform.android => android,
      _ => throw UnsupportedError(
        'Firebase is set up for web and Android only.',
      ),
    };
  }

  static const web = FirebaseOptions(
    apiKey: 'AIzaSyBQ9s0aJr69_IG5rVKze8d3woqRmnd2UOg',
    appId: '1:929398579537:web:77961321b41e4c5e7af370',
    messagingSenderId: '929398579537',
    projectId: 'arabic-learning-be10c',
    authDomain: 'arabic-learning-be10c.firebaseapp.com',
    storageBucket: 'arabic-learning-be10c.firebasestorage.app',
    measurementId: 'G-1RNBX222XN',
  );

  static const android = FirebaseOptions(
    apiKey: 'AIzaSyB1xzLg9Owp9K_gYcZLkrEat5qKlasAdr8',
    appId: '1:929398579537:android:97592cff48c566177af370',
    messagingSenderId: '929398579537',
    projectId: 'arabic-learning-be10c',
    storageBucket: 'arabic-learning-be10c.firebasestorage.app',
  );
}
