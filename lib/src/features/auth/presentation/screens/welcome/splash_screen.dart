import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_size.dart';
import 'splash_brand.dart';
import 'splash_loader.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _intro;
  late final AnimationController _ambient;

  @override
  void initState() {
    super.initState();
    _intro = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..forward();

    _ambient = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 7),
    )..repeat();
  }

  @override
  void dispose() {
    _intro.dispose();
    _ambient.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          _AmbientBackground(animation: _ambient),
          SafeArea(
            child: _SplashBody(intro: _intro, ambient: _ambient),
          ),
        ],
      ),
    );
  }
}

class _AmbientBackground extends StatelessWidget {
  const _AmbientBackground({required this.animation});

  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return IgnorePointer(
      child: AnimatedBuilder(
        animation: animation,
        builder: (context, _) {
          final t = animation.value * 2 * math.pi;
          return Stack(
            children: [
              _orb(
                size: size.width * 0.9,
                color: const Color.fromRGBO(108, 99, 255, 0.30),
                left: -size.width * 0.35 + math.sin(t) * 24,
                top: -size.width * 0.25 + math.cos(t) * 24,
              ),
              _orb(
                size: size.width * 1.0,
                color: const Color.fromRGBO(0, 212, 255, 0.20),
                left: size.width * 0.35 + math.cos(t + 1.5) * 28,
                top: size.height * 0.62 + math.sin(t + 1.5) * 28,
              ),
              _orb(
                size: size.width * 0.6,
                color: const Color.fromRGBO(255, 107, 203, 0.16),
                left: size.width * 0.55 + math.sin(t + 3) * 20,
                top: size.height * 0.08 + math.cos(t + 3) * 20,
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _orb({
    required double size,
    required Color color,
    required double left,
    required double top,
  }) {
    return Positioned(
      left: left,
      top: top,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(colors: [color, color.withAlpha(0)]),
        ),
      ),
    );
  }
}

class _SplashBody extends StatelessWidget {
  const _SplashBody({required this.intro, required this.ambient});

  final AnimationController intro;
  final AnimationController ambient;

  CurvedAnimation _curve(double begin, double end, Curve curve) =>
      CurvedAnimation(
        parent: intro,
        curve: Interval(begin, end, curve: curve),
      );

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    final brandFade = _curve(0.00, 0.40, Curves.easeOut);
    final brandScale = Tween<double>(
      begin: 0.80,
      end: 1.0,
    ).animate(_curve(0.00, 0.50, Curves.easeOutBack));
    final taglineFade = _curve(0.35, 0.70, Curves.easeOut);
    final taglineSlide = Tween<Offset>(
      begin: const Offset(0, 0.6),
      end: Offset.zero,
    ).animate(_curve(0.35, 0.70, Curves.easeOutCubic));
    final loaderFade = _curve(0.55, 0.90, Curves.easeOut);
    final footerFade = _curve(0.75, 1.00, Curves.easeOut);

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.horizontalPadding,
      ),
      child: Column(
        children: [
          const Spacer(flex: 3),

          FadeTransition(
            opacity: brandFade,
            child: ScaleTransition(
              scale: brandScale,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  _PulseGlow(animation: ambient),
                  const SplashBrand(),
                ],
              ),
            ),
          ),

          const SizedBox(height: 18),

          FadeTransition(
            opacity: taglineFade,
            child: SlideTransition(
              position: taglineSlide,
              child: Text(
                'Your campus, always in flow',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  letterSpacing: 1.4,
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).colorScheme.onSurface.withAlpha(150),
                ),
              ),
            ),
          ),

          const SizedBox(height: 36),

          FadeTransition(opacity: loaderFade, child: const Loader()),

          const Spacer(flex: 4),

          FadeTransition(
            opacity: footerFade,
            child: Text(
              'Made for students, by students',
              style: TextStyle(
                fontSize: 12,
                letterSpacing: 0.8,
                color: Theme.of(context).colorScheme.onSurface.withAlpha(110),
              ),
            ),
          ),

          SizedBox(height: size.height * 0.025),
        ],
      ),
    );
  }
}

class _PulseGlow extends StatelessWidget {
  const _PulseGlow({required this.animation});

  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) {
        final pulse = 1 + 0.10 * math.sin(animation.value * 2 * math.pi * 2);
        return Transform.scale(
          scale: pulse,
          child: Container(
            width: 230,
            height: 230,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  Color.fromRGBO(108, 99, 255, 0.35),
                  Color.fromRGBO(108, 99, 255, 0.0),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
