import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// Smooth fade + gentle slide-up entrance animation for cards and sections.
class HeritageEntrance extends StatefulWidget {
  const HeritageEntrance({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 420),
  });

  final Widget child;
  final Duration delay;
  final Duration duration;

  @override
  State<HeritageEntrance> createState() => _HeritageEntranceState();
}

class _HeritageEntranceState extends State<HeritageEntrance>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    _opacity = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.06),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );

    if (widget.delay == Duration.zero) {
      _controller.forward();
    } else {
      Future<void>.delayed(widget.delay, () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}

/// Centers content with a comfortable maximum width on tablets and desktops.
class HeritageResponsiveContainer extends StatelessWidget {
  const HeritageResponsiveContainer({
    super.key,
    required this.child,
    this.maxWidth = 760,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}

/// Subtle ornamental arch & diamond lattice illustration for heritage banners.
class HeritageArchPattern extends StatelessWidget {
  const HeritageArchPattern({super.key, this.color = HeritageColors.goldLight});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _ArchPatternPainter(color: color),
      child: const SizedBox.expand(),
    );
  }
}

class _ArchPatternPainter extends CustomPainter {
  _ArchPatternPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withValues(alpha: 0.14)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    // Subtle concentric heritage arches on the right side
    final center = Offset(size.width * 0.92, size.height * 0.95);
    for (var i = 1; i <= 4; i++) {
      canvas.drawCircle(center, i * 32.0, paint);
    }

    // Minimal diamond motif accents
    final diamondPaint = Paint()
      ..color = color.withValues(alpha: 0.22)
      ..style = PaintingStyle.fill;
    for (final offset in [
      Offset(size.width * 0.72, size.height * 0.22),
      Offset(size.width * 0.84, size.height * 0.36),
      Offset(size.width * 0.65, size.height * 0.42),
    ]) {
      final path = Path()
        ..moveTo(offset.dx, offset.dy - 5)
        ..lineTo(offset.dx + 5, offset.dy)
        ..lineTo(offset.dx, offset.dy + 5)
        ..lineTo(offset.dx - 5, offset.dy)
        ..close();
      canvas.drawPath(path, diamondPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _ArchPatternPainter oldDelegate) =>
      oldDelegate.color != color;
}
