import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:video_player/video_player.dart';

import '../../../../../app/routes/route_name.dart';
import '../../../../../core/constants/app_colors.dart';

const String _videoAsset = 'assets/videos/onboarding.mp4';
const String _fallbackImage = 'assets/images/onboarding_logo.png';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(child: OnboardingData()),
    );
  }
}

class OnboardingData extends StatefulWidget {
  const OnboardingData({super.key});

  @override
  State<OnboardingData> createState() => _OnboardingDataState();
}

class _OnboardingDataState extends State<OnboardingData>
    with SingleTickerProviderStateMixin {
  late final AnimationController _intro;
  VideoPlayerController? _video;
  bool _videoReady = false;

  @override
  void initState() {
    super.initState();
    _intro = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..forward();
    _initVideo();
  }

  Future<void> _initVideo() async {
    final controller = VideoPlayerController.asset(_videoAsset);
    try {
      await controller.initialize();
      if (!mounted) {
        await controller.dispose();
        return;
      }
      await controller.setLooping(true);
      await controller.setVolume(0);
      await controller.play();
      setState(() {
        _video = controller;
        _videoReady = true;
      });
    } catch (_) {
      await controller.dispose();
    }
  }

  @override
  void dispose() {
    _intro.dispose();
    _video?.dispose();
    super.dispose();
  }

  Animation<double> _fade(double begin, double end) => CurvedAnimation(
    parent: _intro,
    curve: Interval(begin, end, curve: Curves.easeOut),
  );

  Animation<Offset> _slide(double begin, double end) =>
      Tween<Offset>(begin: const Offset(0, 0.25), end: Offset.zero).animate(
        CurvedAnimation(
          parent: _intro,
          curve: Interval(begin, end, curve: Curves.easeOutCubic),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppColors.pageGradient),
      child: Column(
        children: [
          Expanded(
            child: FadeTransition(
              opacity: _fade(0.0, 0.4),
              child: ScaleTransition(
                scale: Tween<double>(begin: 0.94, end: 1.0).animate(
                  CurvedAnimation(
                    parent: _intro,
                    curve: const Interval(0.0, 0.5, curve: Curves.easeOutBack),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: _HeroCard(video: _video, ready: _videoReady),
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),

          FadeTransition(
            opacity: _fade(0.30, 0.65),
            child: SlideTransition(
              position: _slide(0.30, 0.65),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    Text(
                      'Your whole campus,\nin one flow',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 28,
                        height: 1.2,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Timetables, notices and events,\nalways at your fingertips.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.4,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 18),

          FadeTransition(
            opacity: _fade(0.45, 0.80),
            child: const Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                _FeatureChip(icon: Icons.schedule_rounded, label: 'Timetable'),
                _FeatureChip(icon: Icons.event_rounded, label: 'Events'),
                _FeatureChip(
                  icon: Icons.notifications_active_rounded,
                  label: 'Notices',
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          FadeTransition(
            opacity: _fade(0.60, 1.0),
            child: SlideTransition(
              position: _slide(0.60, 1.0),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Buttons(
                  fontSize: 17,
                  textColor: AppColors.textOnPrimary,
                  buttonColor: AppColors.primary,
                  text: 'Get Started',
                  pageName: RouteName.roleSelectScreenName,
                ),
              ),
            ),
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.video, required this.ready});

  final VideoPlayerController? video;
  final bool ready;

  @override
  Widget build(BuildContext context) {
    final controller = video;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadowSoft,
            blurRadius: 30,
            offset: Offset(0, 14),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(32),
        child: Stack(
          fit: StackFit.expand,
          children: [
            const DecoratedBox(
              decoration: BoxDecoration(gradient: AppColors.heroGradient),
            ),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 600),
              child: (ready && controller != null)
                  ? FittedBox(
                      key: const ValueKey('video'),
                      fit: BoxFit.cover,
                      clipBehavior: Clip.hardEdge,
                      child: SizedBox(
                        width: controller.value.size.width,
                        height: controller.value.size.height,
                        child: VideoPlayer(controller),
                      ),
                    )
                  : Padding(
                      key: const ValueKey('image'),
                      padding: const EdgeInsets.all(28),
                      child: Image.asset(_fallbackImage, fit: BoxFit.contain),
                    ),
            ),

            const Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: 90,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.heroOverlayStart,
                      AppColors.heroOverlayEnd,
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureChip extends StatelessWidget {
  const _FeatureChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: AppColors.accent),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class Buttons extends StatefulWidget {
  final String text;
  final Color buttonColor;
  final String pageName;
  final Color? textColor;
  final double fontSize;

  const Buttons({
    super.key,
    required this.text,
    required this.pageName,
    required this.buttonColor,
    required this.textColor,
    required this.fontSize,
  });

  @override
  State<Buttons> createState() => _ButtonsState();
}

class _ButtonsState extends State<Buttons> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed != value) setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: _pressed ? 0.97 : 1.0,
      duration: const Duration(milliseconds: 120),
      child: Container(
        width: double.infinity,
        height: 54,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: [widget.buttonColor, AppColors.accent],
          ),
          boxShadow: const [
            BoxShadow(
              color: AppColors.shadowStrong,
              blurRadius: 18,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => context.pushNamed(widget.pageName),
            onHighlightChanged: _setPressed,
            borderRadius: BorderRadius.circular(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  widget.text,
                  style: TextStyle(
                    color: widget.textColor ?? AppColors.textOnPrimary,
                    fontWeight: FontWeight.bold,
                    fontSize: widget.fontSize,
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  Icons.arrow_forward_rounded,
                  color: widget.textColor ?? AppColors.textOnPrimary,
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
