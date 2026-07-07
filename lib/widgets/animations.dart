import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';
import '../theme/app_theme.dart';

class FadeInSlide extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final Duration delay;
  final Offset beginOffset;
  final bool animateOnlyOnce;

  const FadeInSlide({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 800),
    this.delay = Duration.zero,
    this.beginOffset = const Offset(0, 0.1),
    this.animateOnlyOnce = true,
  });

  @override
  State<FadeInSlide> createState() => _FadeInSlideState();
}

class _FadeInSlideState extends State<FadeInSlide>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacityAnimation;
  late Animation<Offset> _slideAnimation;
  bool _hasAnimated = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    _slideAnimation =
        Tween<Offset>(begin: widget.beginOffset, end: Offset.zero).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
  }

  void _startAnimation() async {
    if (_hasAnimated && widget.animateOnlyOnce) return;

    if (widget.delay > Duration.zero) {
      await Future.delayed(widget.delay);
    }
    if (mounted) {
      _controller.forward();
      _hasAnimated = true;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: ValueKey(
          'fade-in-${widget.child.hashCode}-${widget.delay.inMilliseconds}'),
      onVisibilityChanged: (visibilityInfo) {
        if (visibilityInfo.visibleFraction > 0.1) {
          _startAnimation();
        }
      },
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Opacity(
            opacity: _opacityAnimation.value,
            child: FractionalTranslation(
              translation: _slideAnimation.value,
              child: widget.child,
            ),
          );
        },
      ),
    );
  }
}

class HoverScale extends StatefulWidget {
  final Widget child;
  final double scale;
  const HoverScale({super.key, required this.child, this.scale = 1.05});

  @override
  State<HoverScale> createState() => _HoverScaleState();
}

class _HoverScaleState extends State<HoverScale> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedScale(
        scale: _isHovered ? widget.scale : 1.0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        child: widget.child,
      ),
    );
  }
}

/// A premium interactive animated background with gradients, floating particles,
/// and parallax effects.
class AnimatedBackground extends StatefulWidget {
  final ScrollController? scrollController;
  const AnimatedBackground({super.key, this.scrollController});

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Particle> _particles;
  Offset _mousePosition = Offset.zero;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 30),
    )..repeat();

    _particles = List.generate(60, (index) => Particle());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onHover: (event) {
        setState(() {
          _mousePosition = event.localPosition;
        });
      },
      child: AnimatedBuilder(
        animation: Listenable.merge([
          _controller,
          if (widget.scrollController != null) widget.scrollController!,
        ]),
        builder: (context, child) {
          return RepaintBoundary(
            child: CustomPaint(
              painter: BackgroundPainter(
                animationValue: _controller.value,
                scrollOffset: widget.scrollController?.hasClients == true
                    ? widget.scrollController!.offset
                    : 0,
                particles: _particles,
                mousePosition: _mousePosition,
                primaryColor: AppThemeData.primaryColor,
              ),
              child: const SizedBox.expand(),
            ),
          );
        },
      ),
    );
  }
}

class Particle {
  late double x;
  late double y;
  late double size;
  late double speed;
  late double opacity;
  late double drift;
  late double depth;

  Particle() {
    reset();
  }

  void reset() {
    final random = math.Random();
    x = random.nextDouble();
    y = random.nextDouble();
    size = random.nextDouble() * 3 + 1;
    speed = random.nextDouble() * 0.02 + 0.005;
    opacity = random.nextDouble() * 0.3 + 0.1;
    drift = random.nextDouble() * math.pi * 2;
    depth = random.nextDouble() * 0.5 + 0.5;
  }
}

class BackgroundPainter extends CustomPainter {
  final double animationValue;
  final double scrollOffset;
  final List<Particle> particles;
  final Offset mousePosition;
  final Color primaryColor;

  BackgroundPainter({
    required this.animationValue,
    required this.scrollOffset,
    required this.particles,
    required this.mousePosition,
    required this.primaryColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    _drawGradients(canvas, size);
    _drawParticles(canvas, size);
  }

  void _drawParticles(Canvas canvas, Size size) {
    final paint = Paint()
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1);

    for (var particle in particles) {
      // Calculate animated positions
      double px = particle.x * size.width;
      // Scroll moves particles up
      double py = (particle.y * size.height - (scrollOffset * particle.speed * 10 * particle.depth)) % size.height;
      
      // Floating effect: subtle horizontal and vertical drift
      px += math.sin(animationValue * math.pi * 2 + particle.drift) * 20 * particle.depth;
      py += math.cos(animationValue * math.pi * 2 + particle.drift) * 15 * particle.depth;

      // Mouse Parallax effect: subtle push away from mouse
      if (mousePosition != Offset.zero) {
        double dx = (mousePosition.dx - size.width / 2) * particle.speed * 1.5 * particle.depth;
        double dy = (mousePosition.dy - size.height / 2) * particle.speed * 1.5 * particle.depth;
        px += dx;
        py += dy;
      }

      paint.color = primaryColor.withOpacity(particle.opacity);
      canvas.drawCircle(Offset(px, py), particle.size, paint);
    }
  }

  void _drawGradients(Canvas canvas, Size size) {
    final center1 = Offset(
      size.width * 0.2 + math.sin(animationValue * math.pi * 2) * 60,
      size.height * 0.3 + math.cos(animationValue * math.pi * 2) * 60 - scrollOffset * 0.1,
    );
    final paint1 = Paint()
      ..shader = RadialGradient(
        colors: [
          primaryColor.withOpacity(0.15),
          primaryColor.withOpacity(0.0),
        ],
      ).createShader(Rect.fromCircle(center: center1, radius: size.width * 0.6));
    canvas.drawRect(Offset.zero & size, paint1);

    final center2 = Offset(
      size.width * 0.8 + math.cos(animationValue * math.pi * 2) * 100,
      size.height * 0.7 + math.sin(animationValue * math.pi * 2) * 100 - scrollOffset * 0.2,
    );
    final paint2 = Paint()
      ..shader = RadialGradient(
        colors: [
          primaryColor.withOpacity(0.1),
          primaryColor.withOpacity(0.0),
        ],
      ).createShader(Rect.fromCircle(center: center2, radius: size.width * 0.8));
    canvas.drawRect(Offset.zero & size, paint2);
  }

  @override
  bool shouldRepaint(covariant BackgroundPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue ||
           oldDelegate.scrollOffset != scrollOffset ||
           oldDelegate.mousePosition != mousePosition;
  }
}
