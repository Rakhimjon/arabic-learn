import 'package:arabic_learn/application/var_status.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:flutter/cupertino.dart';

/// Loading spinner, error with retry, or [child] once loaded.
class StatusView extends StatelessWidget {
  final VarStatus status;
  final VoidCallback onRetry;
  final WidgetBuilder builder;

  const StatusView({
    super.key,
    required this.status,
    required this.onRetry,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    if (status.isSuccess) return builder(context);
    if (status.isFail) {
      return Center(
        child: Column(
          mainAxisSize: .min,
          children: [
            Text(Words.happenError.str),
            const SizedBox(height: 12),
            CupertinoButton(onPressed: onRetry, child: Text(Words.retry.str)),
          ],
        ),
      );
    }
    return const Center(child: CupertinoActivityIndicator());
  }
}
