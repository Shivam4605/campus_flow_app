import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/utils/widgets/flutter_toast.dart';
import '../../../../../core/utils/widgets/pop_button.dart';
import '../../riverpod_providers/sign.up.controller/sign_up_controller.dart';
import '../../riverpod_providers/welcome.controller/role_select_provider.dart';
import '../welcome/splash_loader.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen>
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
        leading: const SignUpScreenAppBar(),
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
                  _reveal(0.0, 0.55, const SignUpLogo()),
                  const SizedBox(height: 28),
                  _reveal(0.25, 1.0, const SignUpForms()),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class SignUpScreenAppBar extends StatelessWidget {
  const SignUpScreenAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return const PopButton();
  }
}

class SignUpForms extends ConsumerStatefulWidget {
  const SignUpForms({super.key});

  @override
  ConsumerState<SignUpForms> createState() => _SignUpFormsState();
}

class _SignUpFormsState extends ConsumerState<SignUpForms> {
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool obscurePassword = true;

  @override
  void initState() {
    super.initState();
    _passwordController.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();

    await userSignUp(
      context: context,
      fullName: _fullNameController.text.trim(),
      email: _emailController.text.trim(),
      password: _passwordController.text.trim(),
      selectedRole: ref.read(roleSelectProvider),
      ref: ref,
    );

    _fullNameController.clear();
    _emailController.clear();
    _passwordController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final signUpProvider = ref.watch(signUpControllerProvider);
    final String role = ref.watch(roleSelectProvider);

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
          if (role.isNotEmpty) ...[
            _RoleChip(role: role),
            const SizedBox(height: 18),
          ],

          _AuthField(
            label: 'Full Name',
            hint: 'Your full name',
            icon: Icons.person_outline_rounded,
            controller: _fullNameController,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
          ),

          const SizedBox(height: 14),

          _AuthField(
            label: 'College Email',
            hint: 'you@college.edu',
            icon: Icons.mail_outline_rounded,
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
          ),

          const SizedBox(height: 14),

          _AuthField(
            label: 'Password',
            hint: 'Create a password',
            icon: Icons.lock_outline_rounded,
            controller: _passwordController,
            obscureText: obscurePassword,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _submit(),
            suffix: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => setState(() => obscurePassword = !obscurePassword),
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

          const SizedBox(height: 12),

          // _StrengthBar(password: _passwordController.text),
          const SizedBox(height: 22),

          _GradientButton(
            onTap: signUpProvider ? null : _submit,
            child: signUpProvider
                ? const Center(child: Loader())
                : const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Create Account',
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

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Already have an account? ",
                style: TextStyle(
                  fontSize: 13.5,
                  color: AppColors.textSecondary,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: const Text(
                  'Sign in',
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

class _RoleChip extends StatelessWidget {
  const _RoleChip({required this.role});

  final String role;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.backgroundSoft,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.verified_user_rounded,
            size: 16,
            color: AppColors.accent,
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              'Signing up as $role',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// class _StrengthBar extends StatelessWidget {
//   const _StrengthBar({required this.password});

//   final String password;

//   int get _score {
//     if (password.isEmpty) return 0;
//     int s = 0;
//     if (password.length >= 6) s++;
//     if (password.length >= 10) s++;
//     if (RegExp(r'[A-Z]').hasMatch(password) &&
//         RegExp(r'[a-z]').hasMatch(password)) {
//       s++;
//     }
//     if (RegExp(r'[0-9]').hasMatch(password) &&
//         RegExp(r'[^A-Za-z0-9]').hasMatch(password)) {
//       s++;
//     }
//     return s.clamp(1, 4);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final score = _score;
//     final Color color = score <= 1
//         ? AppColors.error
//         : score == 2
//         ? AppColors.warning
//         : AppColors.success;
//     final String label = password.isEmpty
//         ? 'Use 6+ characters'
//         : score <= 1
//         ? 'Weak'
//         : score == 2
//         ? 'Fair'
//         : score == 3
//         ? 'Good'
//         : 'Strong';

//     return Row(
//       children: [
//         Expanded(
//           child: Row(
//             children: List.generate(4, (i) {
//               return Expanded(
//                 child: AnimatedContainer(
//                   duration: const Duration(milliseconds: 250),
//                   height: 5,
//                   margin: EdgeInsets.only(right: i == 3 ? 0 : 6),
//                   decoration: BoxDecoration(
//                     color: i < score ? color : AppColors.divider,
//                     borderRadius: BorderRadius.circular(4),
//                   ),
//                 ),
//               );
//             }),
//           ),
//         ),
//         const SizedBox(width: 12),
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: 12,
//             fontWeight: FontWeight.w600,
//             color: password.isEmpty ? AppColors.textHint : color,
//           ),
//         ),
//       ],
//     );
//   }
// }

/// Input field that highlights itself while focused.
class _AuthField extends StatefulWidget {
  const _AuthField({
    required this.label,
    required this.hint,
    required this.icon,
    required this.controller,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.none,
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
  final TextCapitalization textCapitalization;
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
      if (mounted) setState(() {});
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
                  textCapitalization: widget.textCapitalization,
                  onSubmitted: widget.onSubmitted,
                  cursorColor: AppColors.accent,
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
            onHighlightChanged: (v) {
              if (_pressed != v) setState(() => _pressed = v);
            },
            child: widget.child,
          ),
        ),
      ),
    );
  }
}

class SignUpLogo extends StatelessWidget {
  const SignUpLogo({super.key});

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
          'Create Account',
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
          'Join Campus Flow in less than a minute.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14.5, color: AppColors.textSecondary),
        ),
      ],
    );
  }
}

Future<void> userSignUp({
  required BuildContext context,
  required String fullName,
  required String email,
  required String password,
  required WidgetRef ref,
  required String selectedRole,
}) async {
  if (fullName.isEmpty || email.isEmpty || password.isEmpty) {
    await FlutterToast(
      backgroundColor: Colors.black,
      msg: 'All Field is Required',
      fontSize: 15,
      textColor: Colors.white,
    ).flutterToastWidgets();
    return;
  }

  try {
    UserCredential? userCredential = await ref
        .read(signUpControllerProvider.notifier)
        .signUpUser(
          fullName: fullName,
          email: email,
          password: password,
          selectedRole: selectedRole,
        );

    if (userCredential != null) {
      await FlutterToast(
        backgroundColor: Colors.black,
        msg: 'Sign Up Successfully',
        fontSize: 15,
        textColor: Colors.white,
      ).flutterToastWidgets();
    }

    log("userCreadential : $userCredential");
  } on FirebaseAuthException catch (e) {
    if (!context.mounted) return;

    await FlutterToast(
      backgroundColor: Colors.black,
      msg: e.message.toString(),
      fontSize: 15,
      textColor: Colors.white,
    ).flutterToastWidgets();
  }
}
