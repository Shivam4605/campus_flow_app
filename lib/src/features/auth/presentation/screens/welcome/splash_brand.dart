import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_size.dart';
import '../../../../../core/constants/app_text.dart';
import '../../riverpod_providers/login.controller/user_controller.dart';

class SplashBrand extends StatelessWidget {
  const SplashBrand({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const ImageAnimation(),
        const Text(
          AppStrings.appName,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: AppSizes.titleFontSize,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
            letterSpacing: -1,
          ),
        ),

        const SizedBox(height: 5),

        const Text(
          AppStrings.tagline,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: AppSizes.taglineFontSize,
            fontWeight: FontWeight.w400,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

class ImageAnimation extends ConsumerStatefulWidget {
  const ImageAnimation({super.key});

  @override
  ConsumerState<ImageAnimation> createState() => ImageAnimationState();
}

class ImageAnimationState extends ConsumerState<ImageAnimation>
    with TickerProviderStateMixin {
  late Animation<double> opacity;
  late Animation<double> scale;
  late AnimationController opacityAnimationController;

  @override
  void initState() {
    super.initState();

    opacityAnimationController = AnimationController(
      vsync: this,
      animationBehavior: AnimationBehavior.preserve,
      duration: const Duration(milliseconds: 2000),
    );

    opacity = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(opacityAnimationController);

    scale = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: opacityAnimationController,
        curve: Curves.elasticOut,
      ),
    );

    opacityAnimationController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _navigateToNextScreen();
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted) {
          opacityAnimationController.forward();
        }
      });
    });
  }

  void _navigateToNextScreen() async {
    final provider = ref.read(userControllerProvider);

    await ref.read(userControllerProvider.notifier).loadUserDataFromPrefs();

    if (!mounted) return;

    if (provider.isLoggedIn) {
      context.pushReplacementNamed('student_home_screen');
    } else {
      context.pushReplacementNamed('onboarding_screen');
    }
  }

  @override
  void dispose() {
    opacityAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: scale,
      child: FadeTransition(
        opacity: opacity,
        child: Image.asset("assets/images/app_logo.png"),
      ),
    );
  }
}
