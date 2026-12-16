//
//  video_card.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 16.12.2026.
//
//  Thumbnail of the lesson's YouTube video; a tap opens it on YouTube.
//

import 'package:arabic_learn/common/theme/core/functions.dart';
import 'package:arabic_learn/domain/models/content/video_model.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class VideoCard extends StatelessWidget {
  final VideoModel video;

  const VideoCard({super.key, required this.video});

  @override
  Widget build(BuildContext context) => Card(
    clipBehavior: .antiAlias,
    child: InkWell(
      onTap: () => launchUrl(video.watchUrl),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Stack(
              fit: .expand,
              children: [
                Image.network(
                  video.thumbnailUrl,
                  fit: .cover,
                  errorBuilder: (_, _, _) =>
                      const ColoredBox(color: Colors.black12),
                ),
                const Center(
                  child: Icon(
                    Icons.play_circle_fill,
                    size: 64,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const .all(12),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(video.title, style: context.textStyles.body),
                Text(video.teacher, style: context.textStyles.secondary),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
