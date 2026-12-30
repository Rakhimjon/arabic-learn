//
//  sync_service.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 18.12.2026.
//
//  Signs in with Google (Firebase Auth) and keeps progress the same
//  on every device: one Firestore document per user, users/{uid}, merged
//  with this device's progress both ways.
//

import 'dart:async';
import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../../../domain/models/progress/progress_merge.dart';
import '../../../firebase_options.dart';
import '../cache/app_cache.dart';

@Singleton()
class SyncService {
  final AppCache _cache;

  SyncService(this._cache);

  FirebaseAuth get _auth => FirebaseAuth.instance;

  /// True once Firebase has started; stays false on platforms without it
  /// (see main.dart) and when it could not be loaded.
  ValueListenable<bool> get enabled => _enabled;
  final _enabled = ValueNotifier(false);
  Future<void>? _connecting;

  StreamSubscription<void>? _remote, _local;
  Timer? _debounce;
  ProgressJson? _lastRemote;

  Stream<User?> get user => _auth.userChanges();

  User? get currentUser => _auth.currentUser;

  /// Call once at start: starts Firebase with [init], then follows sign-in
  /// and sign-out.
  Future<void> connect(Future<void> Function() init) =>
      _connecting = _connect(init);

  Future<void> _connect(Future<void> Function() init) async {
    try {
      await init();
    } catch (e) {
      debugPrint('Sync is off, Firebase did not start: $e');
      return;
    }
    // Firebase wants App Check on before its other services. On iOS the SDK
    // still asks for one DeviceCheck token by itself at start; that "App not
    // registered" line in the log is harmless.
    await _activateAppCheck();
    _auth.authStateChanges().listen(_onUser);
    _enabled.value = true;
  }

  /// Lets the developer's own iPhone and simulator through, where reCAPTCHA
  /// scores the app as a bot. Comes from .env.local.json (not in git) with
  /// --dart-define-from-file. It is a secret: never publish a build with it.
  static const _debugToken = String.fromEnvironment('APP_CHECK_DEBUG_TOKEN');

  /// Proves to Google that requests come from this app; the online tutor is
  /// refused without it. Sync works either way.
  Future<void> _activateAppCheck() async {
    try {
      await FirebaseAppCheck.instance.activate(
        providerWeb: kDebugMode
            ? WebDebugProvider()
            : ReCaptchaEnterpriseProvider(RecaptchaKeys.web),
        // reCAPTCHA also works for apps installed outside the stores.
        providerAndroid: const AndroidReCaptchaProvider(RecaptchaKeys.android),
        providerApple: _debugToken.isEmpty
            ? const AppleReCaptchaProvider(RecaptchaKeys.ios)
            : const AppleDebugProvider(debugToken: _debugToken),
      );
    } catch (e) {
      debugPrint('App Check did not start: $e');
    }
  }

  /// Waits for Firebase to start; false when it could not, or not in time.
  Future<bool> ready() async {
    await _connecting?.timeout(const Duration(seconds: 8), onTimeout: () {});
    return _enabled.value;
  }

  Future<void> signInWithGoogle() => _signIn(GoogleAuthProvider());

  /// Progress stays on this device after sign-out.
  Future<void> signOut() => _auth.signOut();

  /// Deletes progress here and, when signed in, on every device: the account
  /// keeps the time of the reset, so a device that still has the old progress
  /// deletes it instead of bringing it back.
  Future<void> resetProgress() async {
    if (!_enabled.value) {
      // Clear this device now; the account's copy as soon as we can reach it.
      await _cache.resetProgress();
      await _connecting;
      if (!_enabled.value) return;
      await _auth.authStateChanges().first;
    }
    final user = currentUser;
    _onUser(null);
    await _cache.resetProgress();
    if (user != null) {
      final seen = _cache.exportProgress(user.uid)['reset_at'] as int? ?? 0;
      final reset = {
        // Later than the last reset, even when this device's clock is behind.
        'reset_at': max(DateTime.now().millisecondsSinceEpoch, seen + 1),
      };
      await _cache.importProgress(user.uid, reset);
      // Not awaited: offline it finishes only when the internet is back.
      // Firestore keeps the write and applies it here at once.
      unawaited(
        _doc(user)
            .set(reset)
            .catchError(
              (Object e) => debugPrint('Progress was not deleted online: $e'),
            ),
      );
    }
    _onUser(user);
  }

  DocumentReference<Map<String, dynamic>> _doc(User user) =>
      FirebaseFirestore.instance.collection('users').doc(user.uid);

  Future<void> _signIn(AuthProvider provider) => kIsWeb
      ? _auth.signInWithPopup(provider)
      : _auth.signInWithProvider(provider);

  void _onUser(User? user) {
    _remote?.cancel();
    _local?.cancel();
    _debounce?.cancel();
    _lastRemote = null;
    if (user == null) return;
    final doc = _doc(user);
    // Another device saved: merge it in, and send back what only we have.
    _remote = doc.snapshots().listen((snap) async {
      final remote = snap.data() ?? const {};
      _lastRemote = remote;
      final back = await _cache.mergeRemote(user.uid, remote);
      if (back != null) await doc.set(back);
    });
    // This device learned something: save it after a short pause.
    _local = _cache.progressChanges.listen((_) {
      _debounce?.cancel();
      _debounce = Timer(const Duration(seconds: 2), () async {
        final remote = _lastRemote;
        if (remote == null) return; // first snapshot not here yet
        final merged = mergeProgress(_cache.exportProgress(user.uid), remote);
        if (!sameProgress(merged, remote)) await doc.set(merged);
      });
    });
  }
}
