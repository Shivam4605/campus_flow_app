import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../app/routes/route_name.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(child: OnboardingData()),
    );
  }
}

class OnboardingData extends StatelessWidget {
  const OnboardingData({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: IntrinsicHeight(
            child: Container(
              color: Colors.white,
              child: Column(
                children: [
                  Expanded(
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20.0,
                          vertical: 20.0,
                        ),
                        child: Image.asset(
                          "assets/onboarding_logo.png",
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Buttons(
                      fontSize: 17,
                      textColor: Colors.white,
                      buttonColor: const Color.fromARGB(255, 9, 48, 113),
                      text: "Get Started",
                      pageName: RouteName.roleSelectScreenName,
                    ),
                  ),

                  const SizedBox(height: 50),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class Buttons extends StatelessWidget {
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
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: Material(
        color: buttonColor,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: () {
            context.pushNamed(pageName);
          },
          borderRadius: BorderRadius.circular(20),
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                color: textColor ?? Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: fontSize,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
