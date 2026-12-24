// Firebase settings for project arabic-learning-be10c (web, Android and iOS),
// written by hand from the Firebase console in the same shape as
// `flutterfire configure` output. These keys identify the app; access is
// guarded by firestore.rules, not by keeping them secret.

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Public reCAPTCHA Enterprise keys for App Check. Each one only works for the
/// domain, Android package or iOS bundle ID set in the Google Cloud console.
abstract final class RecaptchaKeys {
  static const web = '6LdwdE8uAAAAANMhG4I1vfbFeaKJPyDp4JVjKqrt';
  static const android = '6Ldaik8uAAAAAHv-_7tXIZtGCUdvKDzulXM6C_pj';
  static const ios = '6Lel0U8uAAAAAEyjPj5Y3Mi1qlgr6S395nzEVDET';
}

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    return switch (defaultTargetPlatform) {
      TargetPlatform.android => android,
      TargetPlatform.iOS => ios,
      _ => throw UnsupportedError(
        'Firebase is set up for web, Android and iOS only.',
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

  static const ios = FirebaseOptions(
    apiKey: 'AIzaSyB59G8YITXfpdZN6xt1JVckkBpzAemaRlM',
    appId: '1:929398579537:ios:21aac41fed72c4e67af370',
    messagingSenderId: '929398579537',
    projectId: 'arabic-learning-be10c',
    storageBucket: 'arabic-learning-be10c.firebasestorage.app',
    iosClientId:
        '929398579537-ievh56em7l556ovqm0je8e7h2miltvur.apps.googleusercontent.com',
    iosBundleId: 'uz.arabiclearn.arabicLearn',
  );
}
