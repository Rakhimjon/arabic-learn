import 'dart:math';

import 'package:hive_ce/hive.dart';

import '../../../domain/models/progress/history.dart';
import '../../../domain/models/progress/progress.dart';
import '../../../domain/models/progress/progress_merge.dart';
import '../../../domain/models/progress/word_card.dart';
import 'package:injectable/injectable.dart';

import 'cache_service.dart';

@Injectable()
class AppCache {
  final CacheService _cacheService;
  late final Box _box;

  AppCache(this._cacheService) {
    _box = _cacheService.appBox;
  }

  String get theme => _box.get('theme') ?? '';

  Future<void> setTheme(String theme) => _box.put('theme', theme);

  /// Chosen Arabic voice (iOS identifier or name); null = best available.
  String? get voice => _box.get('voice');

  Future<void> setVoice(String key) => _box.put('voice', key);

  /// Relative speech speed, 1.0 = normal; null = app default.
  double? get speechSpeed => _box.get('speech_speed');

  Future<void> setSpeechSpeed(double value) => _box.put('speech_speed', value);

  /// Best quiz result of a lesson, 0–100; null when never taken.
  int? lessonScore(int lessonId) => _box.get('score_$lessonId');

  /// Keeps only the best result.
  Future<void> saveLessonScore(int lessonId, int percent) async {
    await logToday(.quiz, lessonId: lessonId, percent: percent);
    if (percent > (lessonScore(lessonId) ?? -1)) {
      await _box.put('score_$lessonId', percent);
    }
  }

  /// Review deck: one card per Arabic word, kept in a single map.
  List<WordCard> get deck => [
    for (final v in (_box.get('deck') as Map? ?? const {}).values)
      WordCard.fromJson(v as Map),
  ];

  Future<void> saveCard(WordCard card) async {
    await markActiveToday();
    final cards = {for (final c in deck) c.arabic: c};
    if (cards[card.arabic]?.isNew ?? false) {
      // Before the deck: saving the deck makes the review page reload.
      final now = DateTime.now();
      await _box.put('new_words', {
        'day': Progress.dayKey(now),
        'count': _newToday(now) + 1,
      });
    }
    await _putDeck({...cards, card.arabic: card});
  }

  /// Cards to review now, with the daily limit on new words.
  List<WordCard> dueCards(DateTime now) =>
      dueToday(deck, now: now, newToday: _newToday(now));

  int _newToday(DateTime now) {
    final saved = _box.get('new_words') as Map?;
    return saved?['day'] == Progress.dayKey(now) ? saved!['count'] : 0;
  }

  /// Days with a finished quiz or a reviewed card, as Progress.dayKey.
  List<int> get activeDays => [...?(_box.get('days') as List?)?.cast<int>()];

  Future<void> markActiveToday() async {
    final today = Progress.dayKey(DateTime.now());
    final days = activeDays;
    if (days.contains(today)) return;
    // Keep the last year only: enough for any streak shown.
    await _box.put('days', [...days.skip(days.length > 365 ? 1 : 0), today]);
  }

  /// Adds to today's history: the best [percent] of the day, else one more.
  Future<void> logToday(HistoryKind kind, {int? lessonId, int? percent}) async {
    await markActiveToday();
    final day = 'log_${Progress.dayKey(DateTime.now())}';
    final log = {...?(_box.get(day) as Map?)};
    final key = kind.key(lessonId);
    final before = log[key] as int? ?? 0;
    log[key] = percent == null ? before + 1 : max(percent, before);
    await _box.put(day, log);
  }

  /// What was done on each day, newest first.
  List<HistoryDay> get history => historyOf(activeDays, _byKey('log_'));

  /// Last lesson opened, for the Continue card.
  int? get lastLessonId => _box.get('last_lesson');

  Future<void> setLastLesson(int lessonId) => _box.put('last_lesson', lessonId);

  /// Adds only words not in the deck yet, so their boxes are kept.
  /// Cards saved before Uzbek meanings existed get theirs filled in, and a
  /// picture corrected in the lesson is corrected on the card.
  Future<void> addToDeck(List<WordCard> cards) {
    final current = {for (final c in deck) c.arabic: c};
    final changed = <String, WordCard>{
      for (final c in cards)
        if (!current.containsKey(c.arabic))
          c.arabic: c
        else if (current[c.arabic]!.meaningUz == null && c.meaningUz != null)
          c.arabic: current[c.arabic]!.withMeaningUz(c.meaningUz)
        else if (current[c.arabic]!.lessonId == c.lessonId &&
            current[c.arabic]!.image != c.image)
          c.arabic: current[c.arabic]!.withImage(c.image),
    };
    if (changed.isEmpty) return Future.value();
    return _putDeck({...current, ...changed});
  }

  /// Words answered wrong in a quiz come back in today's review.
  Future<void> markMissed(Iterable<String> arabic) {
    final current = {for (final c in deck) c.arabic: c};
    final now = DateTime.now();
    final missed = {
      for (final a in arabic)
        if (current[a] != null) a: current[a]!.missed(now),
    };
    if (missed.isEmpty) return Future.value();
    return _putDeck({...current, ...missed});
  }

  /// Step the user reached in a lesson (0 = start), to resume there.
  int lessonStep(int lessonId) => _box.get('step_$lessonId') ?? 0;

  Future<void> saveLessonStep(int lessonId, int step) =>
      _box.put('step_$lessonId', step);

  /// How many times a lesson's notebook task was finished on this device.
  int notebookTimes(int lessonId) => _box.get('notebook_$lessonId') ?? 0;

  Future<void> countNotebook(int lessonId) async {
    await logToday(.notebook, lessonId: lessonId);
    await _box.put('notebook_$lessonId', notebookTimes(lessonId) + 1);
  }

  /// How many times a lesson's typing task was finished on this device.
  int typingTimes(int lessonId) => _box.get('typing_$lessonId') ?? 0;

  Future<void> countTyping(int lessonId) async {
    await logToday(.typing, lessonId: lessonId);
    await _box.put('typing_$lessonId', typingTimes(lessonId) + 1);
  }

  /// Online tutor questions asked today, for the daily limit.
  int tutorAsked(DateTime now) {
    final saved = _box.get('tutor_asked') as Map?;
    return saved?['day'] == Progress.dayKey(now) ? saved!['count'] : 0;
  }

  Future<void> countTutorQuestion(DateTime now) => _box.put('tutor_asked', {
    'day': Progress.dayKey(now),
    'count': tutorAsked(now) + 1,
  });

  /// Words fall due at midnight without a change to the deck. Saving it again
  /// makes the review tab, its badge and the streak look at the new day.
  Future<void> announceNewDay() =>
      _putDeck({for (final c in deck) c.arabic: c});

  /// Emits whenever the deck changes (tab badge).
  Stream<void> get deckChanges => _box.watch(key: 'deck');

  /// Emits when a quiz score or the deck changes, so open pages refresh.
  Stream<void> get progressChanges => _box.watch().where(
    (e) =>
        const {'deck', 'days', 'last_lesson'}.contains(e.key) ||
        '${e.key}'.startsWith('score_') ||
        '${e.key}'.startsWith('step_') ||
        '${e.key}'.startsWith('notebook_') ||
        '${e.key}'.startsWith('typing_') ||
        '${e.key}'.startsWith('log_'),
  );

  /// Deletes quiz scores, flashcards and history; theme and language stay.
  Future<void> resetProgress() => _box.deleteAll([
    'deck',
    'new_words',
    'days',
    'last_lesson',
    ..._box.keys.where(
      (k) =>
          '$k'.startsWith('score_') ||
          '$k'.startsWith('step_') ||
          '$k'.startsWith('notebook_') ||
          '$k'.startsWith('typing_') ||
          '$k'.startsWith('log_'),
    ),
  ]);

  /// All progress as plain JSON, for sync with the account [uid]. Its reset
  /// time is the last one seen here; null = never synced with this account.
  ProgressJson exportProgress(String uid) => {
    'scores': _byKey('score_'),
    'steps': _byKey('step_'),
    'deck': {for (final c in deck) c.arabic: c.toJson()},
    'days': activeDays,
    'history': _byKey<Map>('log_'),
    'last_lesson': lastLessonId,
    'reset_at': _box.get('reset_at_$uid'),
  };

  /// Merges in what the account [uid] has saved. Returns what to save there,
  /// or null when it already has everything.
  Future<ProgressJson?> mergeRemote(String uid, ProgressJson remote) async {
    final local = exportProgress(uid);
    final merged = mergeProgress(local, remote);
    if (!sameProgress(merged, local)) await importProgress(uid, merged);
    return shouldSendBack(merged, remote) ? merged : null;
  }

  /// Replaces local progress with [p] (already merged with this device's).
  Future<void> importProgress(String uid, ProgressJson p) async {
    final seen = _box.get('reset_at_$uid');
    // Reset on another device: what is only here has to go too.
    if (seen != null && seen != p['reset_at']) await resetProgress();
    await _box.putAll({
      for (final e in (p['scores'] as Map? ?? const {}).entries)
        'score_${e.key}': e.value,
      for (final e in (p['steps'] as Map? ?? const {}).entries)
        'step_${e.key}': e.value,
      for (final e in (p['history'] as Map? ?? const {}).entries)
        'log_${e.key}': e.value,
      'deck': p['deck'] ?? const {},
      'days': [...?(p['days'] as List?)?.cast<int>()],
      if (p['last_lesson'] != null) 'last_lesson': p['last_lesson'],
      'reset_at_$uid': p['reset_at'],
    });
  }

  Map<String, T> _byKey<T>(String prefix) => {
    for (final k in _box.keys)
      if ('$k'.startsWith(prefix)) '$k'.substring(prefix.length): _box.get(k),
  };

  Future<void> _putDeck(Map<String, WordCard> cards) => _box.put('deck', {
    for (final e in cards.entries) e.key: e.value.toJson(),
  });
}
