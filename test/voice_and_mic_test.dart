//
//  voice_and_mic_test.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 28.12.2026.
//
//  The voice and the mic must let go: a stopped voice ends its speak(), and
//  every new mic button hears when the recognizer is done.
//

import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/di.dart';
import 'package:arabic_learn/infrastructure/services/cache/app_cache.dart';
import 'package:arabic_learn/infrastructure/services/speech/speech_service.dart';
import 'package:arabic_learn/presentation/pages/quiz/widgets/speak_write.dart';
import 'package:arabic_learn/presentation/pages/speak/widgets/hear_yourself.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

class _Cache extends Fake implements AppCache {
  @override
  double? get speechSpeed => null;

  @override
  String? get voice => null;
}

class _Speech extends Fake implements SpeechService {
  var stops = 0;

  @override
  var micOn = false;

  @override
  Future<void> stop() async => stops++;

  final compared = <(String, String)>[];

  @override
  Future<void> compare(String text, String recording) async =>
      compared.add((text, recording));
}

const _tts = MethodChannel('flutter_tts');
const _stt = MethodChannel('plugin.csdcorp.com/speech_to_text');
const _record = MethodChannel('com.llfbandit.record/messages');
const _paths = MethodChannel('plugins.flutter.io/path_provider');

void main() {
  final messenger =
      TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
  GoogleFonts.config.allowRuntimeFetching = false;

  testWidgets('a stopped voice ends its speak(), as on iOS', (tester) async {
    messenger.setMockMethodCallHandler(_tts, (call) async {
      return switch (call.method) {
        'getVoices' => [
          {'name': 'Majed', 'locale': 'ar-SA', 'identifier': 'majed'},
        ],
        // The iOS plugin never answers a speak that was stopped.
        'speak' => await Future<Object?>.delayed(const Duration(days: 1)),
        _ => 1,
      };
    });
    final speech = SpeechService(_Cache());
    var ended = false;
    await tester.runAsync(() async {
      speech.speak('نص بلا تسجيل').then((_) => ended = true);
      await Future.delayed(const Duration(milliseconds: 300));
      expect(ended, isFalse);
      await speech.stop();
      await Future.delayed(const Duration(milliseconds: 50));
    });
    expect(ended, isTrue);
  });

  testWidgets('a word tapped while the engine is slow replaces the older one', (
    tester,
  ) async {
    final spoken = <Object?>[];
    messenger.setMockMethodCallHandler(_tts, (call) async {
      switch (call.method) {
        case 'getVoices':
          return [
            {'name': 'Majed', 'locale': 'ar-SA', 'identifier': 'majed'},
          ];
        case 'stop':
          await Future<void>.delayed(const Duration(milliseconds: 100));
        case 'speak':
          final args = call.arguments;
          spoken.add(args is Map ? args['text'] : args);
      }
      return 1;
    });
    final speech = SpeechService(_Cache());
    await tester.runAsync(() async {
      final first = speech.speak('نص أول');
      await Future<void>.delayed(const Duration(milliseconds: 30));
      await Future.wait([first, speech.speak('نص ثان')]);
    });
    expect(spoken, ['نص ثان']);

    // Nothing sounds into an open mic.
    speech.micOn = true;
    await tester.runAsync(() => speech.speak('نص ثالث'));
    expect(spoken, ['نص ثان']);
  });

  testWidgets('the second mic button also stops when the mic is done', (
    tester,
  ) async {
    final speech = _Speech();
    di.registerSingleton<SpeechService>(speech);
    addTearDown(di.reset);
    messenger.setMockMethodCallHandler(_stt, (call) async {
      if (call.method == 'locales') return ['ar-SA:Arabic'];
      return true;
    });
    Future<void> send(String method, String argument) =>
        messenger.handlePlatformMessage(
          _stt.name,
          _stt.codec.encodeMethodCall(MethodCall(method, argument)),
          (_) {},
        );

    for (final round in [1, 2]) {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Speaker(key: ValueKey(round), target: 'بيت', onHeard: (_) {}),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byType(AnimatedContainer));
      await tester.pump();
      await send('notifyStatus', 'listening');
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(
        tester.getSize(find.byType(AnimatedContainer)).width,
        96,
        reason: 'mic button $round is not on',
      );

      // Nothing was heard.
      await send('notifyStatus', 'doneNoResult');
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(
        tester.getSize(find.byType(AnimatedContainer)).width,
        80,
        reason: 'mic button $round still looks on',
      );
    }
    // Otherwise the mic hears the app's own voice.
    expect(speech.stops, 2);

    // The mic did not start: say so, until the next try.
    await tester.tap(find.byType(AnimatedContainer));
    await tester.pump();
    await send(
      'notifyError',
      '{"errorMsg":"error_listen_failed","permanent":true}',
    );
    await tester.pump();
    expect(find.text(Words.micFailed), findsOneWidget);
    await tester.tap(find.byType(AnimatedContainer));
    await tester.pump();
    expect(find.text(Words.micFailed), findsNothing);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 15));
  });

  group('hear yourself', () {
    late List<String> calls;
    late _Speech speech;

    Future<void> open(WidgetTester tester, {bool allowed = true}) async {
      calls = [];
      di.registerSingleton<SpeechService>(speech = _Speech());
      addTearDown(di.reset);
      messenger
        ..setMockMethodCallHandler(_paths, (_) async => '/tmp')
        ..setMockMethodCallHandler(_record, (call) async {
          calls.add(call.method);
          return switch (call.method) {
            'hasPermission' => allowed,
            'isRecording' =>
              calls.contains('start') &&
                  !calls.contains('stop') &&
                  !calls.contains('cancel'),
            'stop' => '/tmp/hear_yourself.wav',
            _ => null,
          };
        });
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: HearYourself(arabic: 'بيت')),
        ),
      );
      await tester.tap(find.text(Words.recordMe));
      await tester.pumpAndSettle();
    }

    testWidgets('records, then plays the model and the recording', (
      tester,
    ) async {
      await open(tester);
      expect(speech.stops, 1, reason: 'the mic hears the app itself');
      expect(calls, contains('start'));
      expect(speech.micOn, isTrue);
      expect(speech.compared, isEmpty);
      await tester.tap(find.text(Words.recordStop));
      await tester.pumpAndSettle();
      expect(speech.compared, [('بيت', '/tmp/hear_yourself.wav')]);
      expect(speech.micOn, isFalse);
      await tester.tap(find.text(Words.hearBoth));
      expect(speech.compared.length, 2);
      expect(find.text(Words.recordAgain), findsOneWidget);
    });

    testWidgets('a forgotten recording stops by itself', (tester) async {
      await open(tester);
      await tester.pump(const Duration(seconds: 21));
      await tester.pumpAndSettle();
      expect(calls, contains('stop'));
      expect(speech.compared.length, 1);
    });

    testWidgets('leaving the page turns the mic off', (tester) async {
      await open(tester);
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
      expect(calls, contains('cancel'));
      expect(speech.micOn, isFalse);
      expect(speech.compared, isEmpty);
    });

    testWidgets('no permission: says so', (tester) async {
      await open(tester, allowed: false);
      expect(calls, isNot(contains('start')));
      expect(speech.micOn, isFalse);
      expect(find.text(Words.micUnavailable), findsOneWidget);
    });
  });

  group('one try at the mic', () {
    late List<String> calls;
    late List<double> scores;

    Future<void> send(String method, String argument) =>
        messenger.handlePlatformMessage(
          _stt.name,
          _stt.codec.encodeMethodCall(MethodCall(method, argument)),
          (_) {},
        );
    Future<void> hear(String words) => send(
      'textRecognition',
      '{"alternates":[{"recognizedWords":"$words","confidence":0.9}],'
          '"resultType":0}',
    );
    Widget speaker({bool done = false}) => MaterialApp(
      home: Scaffold(
        body: Speaker(target: 'هٰذَا بَيْتٌ', done: done, onHeard: scores.add),
      ),
    );
    Future<void> start(WidgetTester tester) async {
      calls = [];
      scores = [];
      di.registerSingleton<SpeechService>(_Speech());
      addTearDown(di.reset);
      messenger.setMockMethodCallHandler(_stt, (call) async {
        calls.add(call.method);
        return call.method == 'locales' ? ['ar-SA:Arabic'] : true;
      });
      await tester.pumpWidget(speaker());
      await tester.pumpAndSettle();
      await tester.tap(find.byType(AnimatedContainer));
      await tester.pump();
      await send('notifyStatus', 'listening');
      await tester.pump();
    }

    testWidgets('all words heard: scored at once, mic off', (tester) async {
      await start(tester);
      expect(di<SpeechService>().micOn, isTrue);
      await hear('هذا');
      expect(scores, isEmpty);
      await hear('هذا بيت');
      expect(scores, [1]);
      expect(di<SpeechService>().micOn, isFalse);
      expect(calls.last, 'cancel');
      await send('notifyStatus', 'done');
      await tester.pump(const Duration(seconds: 3));
      expect(scores, [1], reason: 'scored once');
    });

    testWidgets('a part heard: scored soon after the mic goes off', (
      tester,
    ) async {
      await start(tester);
      await hear('هذا');
      // A browser: no final result ever comes.
      await send('notifyStatus', 'notListening');
      await tester.pump(const Duration(milliseconds: 700));
      expect(scores, [0.5]);
      await tester.pump(const Duration(seconds: 3));
      expect(scores, [0.5]);
    });

    testWidgets('nothing heard: says so', (tester) async {
      await start(tester);
      await send('notifyStatus', 'notListening');
      await tester.pump(const Duration(milliseconds: 2100));
      expect(find.text(Words.micFailed), findsOneWidget);
      expect(scores, isEmpty);
    });

    testWidgets('the answer is shown: the mic goes off', (tester) async {
      await start(tester);
      await tester.pumpWidget(speaker(done: true));
      expect(calls.last, 'cancel');
      await hear('هذا بيت');
      await tester.pump(const Duration(seconds: 3));
      expect(scores, isEmpty);
    });
  });
}
