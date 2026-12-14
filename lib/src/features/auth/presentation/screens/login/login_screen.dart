import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:compus_flow_app/src/app/routes/route_name.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/utils/widgets/flutter_toast.dart';
import '../../../../../core/utils/widgets/pop_button.dart';
import '../../riverpod_providers/login.controller/login_controller.dart';
import '../welcome/splash_loader.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController animationController;

  @override
  void initState() {
    super.initState();

    animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(milliseconds: 100), () {
        if (mounted) {
          animationController.forward();
        }
      });
    });
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  Widget _reveal(double begin, double end, Widget child) {
    final curve = CurvedAnimation(
      parent: animationController,
      curve: Interval(begin, end, curve: Curves.easeOutCubic),
    );

    return FadeTransition(
      opacity: curve,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.08),
          end: Offset.zero,
        ).animate(curve),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        forceMaterialTransparency: true,
        elevation: 0,
        leading: const LoginScreenAppBar(),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.pageGradient),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                children: [
                  _reveal(0.0, 0.55, const LoginLogo()),
                  const SizedBox(height: 28),
                  _reveal(0.25, 1.0, const LoginScreens()),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ==================================================
// LOGIN APP BAR
// ==================================================

class LoginScreenAppBar extends StatelessWidget {
  const LoginScreenAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return const PopButton();
  }
}

// ==================================================
// LOGIN FORM
// ==================================================

class LoginScreens extends ConsumerStatefulWidget {
  const LoginScreens({super.key});

  @override
  ConsumerState<LoginScreens> createState() => _LoginScreensState();
}

class _LoginScreensState extends ConsumerState<LoginScreens> {
  final TextEditingController _emailController = TextEditingController();

  final TextEditingController _passwordController = TextEditingController();

  bool obscurePassword = true;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_isSubmitting || ref.read(loginControllerProvider)) {
      return;
    }

    FocusScope.of(context).unfocus();

    setState(() {
      _isSubmitting = true;
    });

    try {
      await userLogin(
        email: _emailController.text.trim(),
        password: _passwordController.text,
        ref: ref,
        context: context,
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final loginProvider = ref.watch(loginControllerProvider);

    final isLoading = loginProvider || _isSubmitting;

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppColors.border),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadowSoft,
            blurRadius: 30,
            offset: Offset(0, 14),
          ),
        ],
      ),
      child: Column(
        children: [
          _AuthField(
            label: 'Email',
            hint: 'you@college.edu',
            icon: Icons.mail_outline_rounded,
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
          ),

          const SizedBox(height: 14),

          _AuthField(
            label: 'Password',
            hint: 'Enter your password',
            icon: Icons.lock_outline_rounded,
            controller: _passwordController,
            obscureText: obscurePassword,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _submit(),
            suffix: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                setState(() {
                  obscurePassword = !obscurePassword;
                });
              },
              child: Padding(
                padding: const EdgeInsets.all(4),
                child: Icon(
                  obscurePassword
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: AppColors.textHint,
                  size: 20,
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          const ForgetPassword(),

          const SizedBox(height: 12),

          _GradientButton(
            onTap: isLoading ? null : _submit,
            child: isLoading
                ? const Center(child: Loader())
                : const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Sign in',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textOnPrimary,
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(
                        Icons.arrow_forward_rounded,
                        size: 20,
                        color: AppColors.textOnPrimary,
                      ),
                    ],
                  ),
          ),

          const SizedBox(height: 20),

          const _OrDivider(),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: isLoading ? null : () {},
              style: OutlinedButton.styleFrom(
                backgroundColor: AppColors.surface,
                padding: const EdgeInsets.symmetric(vertical: 15),
                side: const BorderSide(color: AppColors.border, width: 1.4),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/google_logo.png',
                    height: 20,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.g_mobiledata_rounded,
                        size: 26,
                        color: AppColors.primary,
                      );
                    },
                  ),

                  const SizedBox(width: 10),

                  const Text(
                    'Sign in with Google',
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Don't have an account? ",
                style: TextStyle(
                  fontSize: 13.5,
                  color: AppColors.textSecondary,
                ),
              ),
              GestureDetector(
                onTap: isLoading
                    ? null
                    : () {
                        context.pushNamed(RouteName.signUpScreenName);
                      },
                child: const Text(
                  'Sign up',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w800,
                    color: AppColors.accent,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ==================================================
// CUSTOM AUTHENTICATION INPUT FIELD
// ==================================================

class _AuthField extends StatefulWidget {
  const _AuthField({
    required this.label,
    required this.hint,
    required this.icon,
    required this.controller,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.onSubmitted,
    this.suffix,
  });

  final String label;
  final String hint;
  final IconData icon;
  final TextEditingController controller;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onSubmitted;
  final Widget? suffix;

  @override
  State<_AuthField> createState() => _AuthFieldState();
}

class _AuthFieldState extends State<_AuthField> {
  final FocusNode _focus = FocusNode();

  @override
  void initState() {
    super.initState();

    _focus.addListener(() {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final focused = _focus.hasFocus;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.fromLTRB(16, 10, 12, 10),
      decoration: BoxDecoration(
        color: focused ? AppColors.surface : AppColors.backgroundSoft,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: focused ? AppColors.accent : AppColors.border,
          width: focused ? 1.8 : 1.2,
        ),
        boxShadow: focused
            ? const [
                BoxShadow(
                  color: Color.fromRGBO(59, 111, 224, 0.16),
                  blurRadius: 14,
                  offset: Offset(0, 6),
                ),
              ]
            : null,
      ),
      child: Row(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: focused
                  ? AppColors.accent
                  : AppColors.accent.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              widget.icon,
              size: 20,
              color: focused ? AppColors.textOnPrimary : AppColors.accent,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: focused ? AppColors.accent : AppColors.textHint,
                  ),
                ),

                TextField(
                  controller: widget.controller,
                  focusNode: _focus,
                  obscureText: widget.obscureText,
                  keyboardType: widget.keyboardType,
                  textInputAction: widget.textInputAction,
                  onSubmitted: widget.onSubmitted,
                  cursorColor: AppColors.accent,
                  autocorrect: !widget.obscureText,
                  enableSuggestions: !widget.obscureText,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                    letterSpacing: widget.obscureText ? 2.0 : 0,
                  ),
                  decoration: InputDecoration(
                    isDense: true,
                    contentPadding: const EdgeInsets.only(top: 4, bottom: 2),
                    border: InputBorder.none,
                    hintText: widget.hint,
                    hintStyle: const TextStyle(
                      fontSize: 14,
                      letterSpacing: 0,
                      color: AppColors.textHint,
                    ),
                  ),
                ),
              ],
            ),
          ),

          if (widget.suffix != null) widget.suffix!,
        ],
      ),
    );
  }
}

// ==================================================
// GRADIENT LOGIN BUTTON
// ==================================================

class _GradientButton extends StatefulWidget {
  const _GradientButton({required this.child, required this.onTap});

  final Widget child;
  final VoidCallback? onTap;

  @override
  State<_GradientButton> createState() => _GradientButtonState();
}

class _GradientButtonState extends State<_GradientButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: _pressed ? 0.97 : 1.0,
      duration: const Duration(milliseconds: 120),
      child: Container(
        width: double.infinity,
        height: 54,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: AppColors.primaryGradient,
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
            borderRadius: BorderRadius.circular(30),
            onTap: widget.onTap,
            onHighlightChanged: (value) {
              if (_pressed != value) {
                setState(() {
                  _pressed = value;
                });
              }
            },
            child: widget.child,
          ),
        ),
      ),
    );
  }
}

// ==================================================
// OR DIVIDER
// ==================================================

class _OrDivider extends StatelessWidget {
  const _OrDivider();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(child: Divider(color: AppColors.divider, thickness: 1.2)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 14),
          child: Text(
            'or continue with',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppColors.textHint,
            ),
          ),
        ),
        Expanded(child: Divider(color: AppColors.divider, thickness: 1.2)),
      ],
    );
  }
}

// ==================================================
// LOGIN LOGO
// ==================================================

class LoginLogo extends StatelessWidget {
  const LoginLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(22),
              boxShadow: const [
                BoxShadow(
                  color: AppColors.shadowStrong,
                  blurRadius: 22,
                  offset: Offset(0, 10),
                ),
              ],
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned(
                  left: 14,
                  top: 14,
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.textOnPrimary,
                        width: 4,
                      ),
                    ),
                  ),
                ),

                Positioned(
                  right: 14,
                  bottom: 14,
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.highlight, width: 4),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 24),

        const Text(
          'Welcome back',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
            letterSpacing: -0.5,
          ),
        ),

        const SizedBox(height: 8),

        const Text(
          'Sign in to continue to Campus Flow.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14.5, color: AppColors.textSecondary),
        ),
      ],
    );
  }
}

// ==================================================
// FORGOT PASSWORD
// ==================================================

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        TextButton(
          onPressed: () {},
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: const Text(
            'Forgot password?',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.accent,
            ),
          ),
        ),
      ],
    );
  }
}

// ==================================================
// USER LOGIN AND ROLE-BASED NAVIGATION
// ==================================================

Future<void> userLogin({
  required BuildContext context,
  required String email,
  required String password,
  required WidgetRef ref,
}) async {
  // Validate input fields
  if (email.trim().isEmpty || password.isEmpty) {
    await _showLoginToast('All fields are required.');

    return;
  }

  try {
    // Authenticate using existing Riverpod controller
    final bool status = await ref
        .read(loginControllerProvider.notifier)
        .login(email: email.trim(), password: password, ref: ref);

    if (!status) {
      return;
    }

    // Retrieve authenticated Firebase user
    final User? user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      await _showLoginToast('Authentication failed. Please try again.');

      return;
    }

    // Retrieve user profile from Firestore
    final DocumentSnapshot<Map<String, dynamic>> userDocument =
        await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .get(const GetOptions(source: Source.server));

    // Validate user profile
    if (!userDocument.exists || userDocument.data() == null) {
      await FirebaseAuth.instance.signOut();

      await _showLoginToast('User profile not found.');

      return;
    }

    final Map<String, dynamic> userData = userDocument.data()!;

    // Retrieve and normalize authenticated role
    final String role = userData['role']?.toString().trim().toLowerCase() ?? '';

    log('Login successful');
    log('Authenticated role: $role');

    // Validate supported roles
    if (role != 'student' && role != 'faculty') {
      await FirebaseAuth.instance.signOut();

      await _showLoginToast('Invalid user role.');

      return;
    }

    if (!context.mounted) {
      return;
    }

    // ==========================================
    // FACULTY AND STUDENT DASHBOARD NAVIGATION
    // ==========================================

    switch (role) {
      case 'faculty':
        log('Opening Faculty Dashboard');

        context.goNamed(RouteName.facultyHomeScreenName);

        break;

      case 'student':
        log('Opening Student Dashboard');

        context.goNamed(RouteName.studentHomeScreenName);

        break;
    }
  } on FirebaseAuthException catch (e) {
    log(
      'Firebase Authentication Error: '
      '${e.code} - ${e.message}',
    );

    await _showLoginToast(e.message ?? 'Authentication failed.');
  } on FirebaseException catch (e) {
    log(
      'Firebase Error: '
      '${e.code} - ${e.message}',
    );

    await FirebaseAuth.instance.signOut();

    await _showLoginToast('Unable to retrieve user profile.');
  } catch (e, stackTrace) {
    log('Login Error', error: e, stackTrace: stackTrace);

    await FirebaseAuth.instance.signOut();

    await _showLoginToast('Unable to complete login. Please try again.');
  }
}

// ==================================================
// REUSABLE LOGIN TOAST
// ==================================================

Future<void> _showLoginToast(String message) async {
  await FlutterToast(
    backgroundColor: Colors.black,
    msg: message,
    fontSize: 15,
    textColor: Colors.white,
  ).flutterToastWidgets();
}
