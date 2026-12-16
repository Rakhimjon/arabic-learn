import 'package:hive_ce/hive.dart';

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
    if (percent > (lessonScore(lessonId) ?? -1)) {
      await _box.put('score_$lessonId', percent);
    }
  }

  /// Review deck: one card per Arabic word, kept in a single map.
  List<WordCard> get deck => [
    for (final v in (_box.get('deck') as Map? ?? const {}).values)
      WordCard.fromJson(v as Map),
  ];

  Future<void> saveCard(WordCard card) =>
      _putDeck({for (final c in deck) c.arabic: c, card.arabic: card});

  /// Adds only words not in the deck yet, so their boxes are kept.
  Future<void> addToDeck(List<WordCard> cards) {
    final current = {for (final c in deck) c.arabic: c};
    final fresh = cards.where((c) => !current.containsKey(c.arabic));
    if (fresh.isEmpty) return Future.value();
    return _putDeck({...current, for (final c in fresh) c.arabic: c});
  }

  /// Emits whenever the deck changes (tab badge).
  Stream<void> get deckChanges => _box.watch(key: 'deck');

  /// Emits when a quiz score or the deck changes, so open pages refresh.
  Stream<void> get progressChanges => _box.watch().where(
    (e) => e.key == 'deck' || '${e.key}'.startsWith('score_'),
  );

  /// Deletes quiz scores and flashcards; theme and language stay.
  Future<void> resetProgress() => _box.deleteAll([
    'deck',
    ..._box.keys.where((k) => '$k'.startsWith('score_')),
  ]);

  Future<void> _putDeck(Map<String, WordCard> cards) => _box.put('deck', {
    for (final e in cards.entries) e.key: e.value.toJson(),
  });
}
