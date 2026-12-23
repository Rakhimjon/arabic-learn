//
//  voice_section.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 16.12.2026.
//
//  Settings section: Arabic voice, speed and a test button.
//

import 'package:arabic_learn/common/theme/core/functions.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/di.dart';
import 'package:arabic_learn/infrastructure/services/speech/speech_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';

import '../../../widgets/ios_page.dart';
import '../../../widgets/listen_button.dart';

/// Short phrase with harakat to judge a voice by.
const _testPhrase = 'السَّلَامُ عَلَيْكُمْ، هٰذَا كِتَابٌ وَذٰلِكَ قَلَمٌ';

class VoiceSection extends StatefulWidget {
  const VoiceSection({super.key});

  @override
  State<VoiceSection> createState() => _VoiceSectionState();
}

class _VoiceSectionState extends State<VoiceSection> {
  final _speech = di<SpeechService>();
  List<ArabicVoice> _voices = const [];
  ArabicVoice? _current;
  late double _speed = _speech.speed;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final voices = await _speech.arabicVoices();
    final current = await _speech.currentVoice();
    if (!mounted) return;
    setState(() {
      _voices = voices;
      _current = current;
    });
  }

  @override
  Widget build(BuildContext context) => CupertinoListSection.insetGrouped(
    header: SectionHeader(Words.voice.str),
    footer: SectionFooter(_footer),
    children: [
      CupertinoListTile(
        title: Text(Words.voice.str),
        additionalInfo: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 200),
          child: Text(
            _current == null ? Words.noVoice.str : _label(_current!),
            overflow: .ellipsis,
          ),
        ),
        trailing: _voices.length > 1 ? const CupertinoListTileChevron() : null,
        onTap: _voices.length > 1 ? _pickVoice : null,
      ),
      Padding(
        padding: const .fromLTRB(16, 10, 16, 6),
        child: Row(
          children: [
            Text(Words.speed.str),
            const SizedBox(width: 12),
            Icon(
              CupertinoIcons.tortoise,
              size: 20,
              color: context.appColors.hint,
            ),
            Expanded(
              child: CupertinoSlider(
                value: _speed,
                min: SpeechService.minSpeed,
                max: SpeechService.maxSpeed,
                divisions: 14,
                onChanged: (v) => setState(() => _speed = v),
                onChangeEnd: _speech.setSpeed,
              ),
            ),
            Icon(CupertinoIcons.hare, size: 20, color: context.appColors.hint),
          ],
        ),
      ),
      CupertinoListTile(
        leading: Icon(
          CupertinoIcons.speaker_2_fill,
          color: context.appColors.primary,
        ),
        title: Text(
          Words.testVoice.str,
          style: TextStyle(color: context.appColors.primary),
        ),
        onTap: _test,
      ),
    ],
  );

  /// Says why nothing is heard when the device has no Arabic voice.
  Future<void> _test() async {
    if (!await _speech.prepare()) {
      if (mounted) await showNoArabicVoice(context);
      return;
    }
    if (_current == null) await _load();
    await _speech.speak(_testPhrase);
  }

  String get _footer {
    if (kIsWeb) return Words.voiceFooterWeb.str;
    return switch (defaultTargetPlatform) {
      TargetPlatform.iOS || TargetPlatform.macOS => Words.voiceFooterIos.str,
      _ => Words.voiceFooterAndroid.str,
    };
  }

  String _label(ArabicVoice v) => '${v.name} · ${_quality(v)}';

  String _quality(ArabicVoice v) => switch (v.score) {
    >= 3 => Words.qualityBest.str,
    2 => Words.qualityGood.str,
    _ => Words.qualityBasic.str,
  };

  /// iOS style picker sheet; the chosen voice plays the test phrase at once.
  void _pickVoice() => showCupertinoModalPopup<void>(
    context: context,
    builder: (sheet) => CupertinoActionSheet(
      title: Text(Words.voice.str),
      actions: [
        for (final v in _voices)
          CupertinoActionSheetAction(
            isDefaultAction: v.key == _current?.key,
            onPressed: () async {
              Navigator.pop(sheet);
              await _speech.selectVoice(v);
              if (mounted) setState(() => _current = v);
              await _speech.speak(_testPhrase);
            },
            child: Text('${v.name} (${v.locale}) · ${_quality(v)}'),
          ),
      ],
      cancelButton: CupertinoActionSheetAction(
        onPressed: () => Navigator.pop(sheet),
        child: Text(Words.cancel.str),
      ),
    ),
  );
}
