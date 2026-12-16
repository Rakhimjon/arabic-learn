import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/domain/models/content/lesson_model.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../routes/routes_path.dart';
import '../../../widgets/arabic_text.dart';

class LessonTile extends StatelessWidget {
  final LessonModel lesson;

  const LessonTile({super.key, required this.lesson});

  @override
  Widget build(BuildContext context) => ListTile(
    leading: CircleAvatar(child: Text('${lesson.number}')),
    title: Text(lesson.topic),
    subtitle: Text(Words.lessonNumber.tr(args: ['${lesson.number}'])),
    trailing: ArabicText(lesson.title, size: 20),
    onTap: () => context.push(RoutesPath.lessonOf(lesson.id)),
  );
}
