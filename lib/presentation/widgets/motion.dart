//
//  motion.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 18.12.2026.
//
//  Small animations shared by lessons, practice and review: slide between
//  screens, pop in, shake on a wrong answer, a card flip and confetti.
//  All of them stand still when the system asks to reduce motion.
//

import 'dart:math';

import 'package:flutter/widgets.dart';

bool _still(BuildContext context) =>
    MediaQuery.maybeDisableAnimationsOf(context) ?? false;

/// Fades and slides in a new child when its key changes.
class SlideSwitcher extends StatelessWidget {
  final Widget child;

  const SlideSwitcher({super.key, required this.child});

  @override
  Widget build(BuildContext context) => AnimatedSwitcher(
    duration: _still(context)
        ? Duration.zero
        : const Duration(milliseconds: 280),
    switchInCurve: Curves.easeOutCubic,
    switchOutCurve: Curves.easeInCubic,
    // New child on top; the old one leaves without taking up space.
    layoutBuilder: (current, previous) => Stack(
      alignment: Alignment.topCenter,
      children: [
        // No bottom: it keeps its own height, also when the new one is shorter.
        ...previous.map((w) => Positioned(top: 0, left: 0, right: 0, child: w)),
        ?current,
      ],
    ),
    transitionBuilder: (child, animation) => FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween(
          begin: const Offset(0.06, 0),
          end: Offset.zero,
        ).animate(animation),
        child: child,
      ),
    ),
    child: child,
  );
}

/// Grows from small to full size once, after [delay].
class PopIn extends StatelessWidget {
  final Widget child;
  final Duration delay;

  const PopIn({super.key, required this.child, this.delay = Duration.zero});

  @override
  Widget build(BuildContext context) {
    if (_still(context)) return child;
    const run = Duration(milliseconds: 420);
    final total = delay + run;
    final start = delay.inMilliseconds / total.inMilliseconds;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: total,
      curve: Interval(start, 1, curve: Curves.elasticOut),
      builder: (_, t, child) => Opacity(
        opacity: t.clamp(0, 1),
        child: Transform.scale(scale: 0.4 + 0.6 * t, child: child),
      ),
      child: child,
    );
  }
}

/// Shakes sideways once when it first builds with [active] true.
class Shake extends StatelessWidget {
  final bool active;
  final Widget child;

  const Shake({super.key, required this.active, required this.child});

  @override
  Widget build(BuildContext context) {
    if (!active || _still(context)) return child;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 450),
      builder: (_, t, child) => Transform.translate(
        // Three swings that fade out.
        offset: Offset(sin(t * pi * 6) * 10 * (1 - t), 0),
        child: child,
      ),
      child: child,
    );
  }
}

/// Turns like a card: [front] while [flipped] is false, else [back].
class FlipCard extends StatelessWidget {
  final bool flipped;
  final Widget front;
  final Widget back;

  const FlipCard({
    super.key,
    required this.flipped,
    required this.front,
    required this.back,
  });

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(end: flipped ? 1 : 0),
    duration: _still(context)
        ? Duration.zero
        : const Duration(milliseconds: 450),
    curve: Curves.easeInOutCubic,
    builder: (_, t, _) {
      final showBack = t >= 0.5;
      // The back face turns the rest of the way, so it never reads mirrored.
      final angle = (showBack ? t - 1 : t) * pi;
      return Transform(
        alignment: Alignment.center,
        transform: Matrix4.identity()
          ..setEntry(3, 2, 0.0012)
          ..rotateY(angle),
        child: showBack ? back : front,
      );
    },
  );
}

/// Coloured paper falling once over its child, for a passed lesson.
class Confetti extends StatefulWidget {
  final Widget child;

  const Confetti({super.key, required this.child});

  @override
  State<Confetti> createState() => _ConfettiState();
}

class _ConfettiState extends State<Confetti>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2600),
  );
  final _pieces = List.generate(70, (_) => _Piece(Random()));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_still(context) &&
        !_controller.isAnimating &&
        _controller.value == 0) {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Stack(
    clipBehavior: Clip.none,
    children: [
      widget.child,
      Positioned.fill(
        child: IgnorePointer(
          child: CustomPaint(painter: _ConfettiPainter(_pieces, _controller)),
        ),
      ),
    ],
  );
}

class _Piece {
  static const _colors = [
    Color(0xFF34C759),
    Color(0xFF007AFF),
    Color(0xFFFFCC00),
    Color(0xFFFF2D55),
    Color(0xFFAF52DE),
  ];

  final double x, drift, speed, spin, delay;
  final Color color;

  _Piece(Random r)
    : x = r.nextDouble(),
      drift = (r.nextDouble() - 0.5) * 0.3,
      speed = 0.6 + r.nextDouble() * 0.6,
      spin = r.nextDouble() * 8,
      delay = r.nextDouble() * 0.3,
      color = _colors[r.nextInt(_colors.length)];
}

class _ConfettiPainter extends CustomPainter {
  final List<_Piece> pieces;
  final Animation<double> progress;

  _ConfettiPainter(this.pieces, this.progress) : super(repaint: progress);

  @override
  void paint(Canvas canvas, Size size) {
    final p = progress.value;
    if (p == 0 || p == 1) return;
    final paint = Paint();
    for (final piece in pieces) {
      final t = ((p - piece.delay) / (1 - piece.delay)).clamp(0.0, 1.0);
      if (t == 0) continue;
      final dx = (piece.x + piece.drift * t) * size.width;
      final dy = -20 + t * piece.speed * (size.height + 40);
      paint.color = piece.color.withValues(alpha: 1 - t * t);
      canvas
        ..save()
        ..translate(dx, dy)
        ..rotate(piece.spin * t * pi)
        ..drawRect(const Rect.fromLTWH(-4, -2.5, 8, 5), paint)
        ..restore();
    }
  }

  @override
  bool shouldRepaint(_ConfettiPainter old) => false;
}
