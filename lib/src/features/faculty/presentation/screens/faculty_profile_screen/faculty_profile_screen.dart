// import 'package:compus_flow_app/src/app/routes/route_name.dart';
// import 'package:compus_flow_app/src/core/constants/app_colors.dart';
// import 'package:compus_flow_app/src/core/dependencies_injection_container/dependency_injection.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// import '../../../../student/presentation/screens/student_home_screen/student_home_screen.dart';

// class FacultyProfileScreen extends StatefulWidget {
//   const FacultyProfileScreen({super.key});
//   @override
//   State<FacultyProfileScreen> createState() => _FacultyProfileScreenState();
// }

// class _FacultyProfileScreenState extends State<FacultyProfileScreen> {
//   String name = 'Prof. Alex Morgan',
//       email = 'faculty@example.edu',
//       office = 'AIML staff room';
//   @override
//   Widget build(BuildContext context) => FacultyPage(
//     title: 'Faculty profile',
//     subtitle: 'Demo professional account',
//     action: IconButton(
//       icon: const Icon(Icons.edit_rounded),
//       onPressed: () async {
//         final v = await facultyForm(
//           context,
//           'Edit profile',
//           ['Name', 'Email', 'Office'],
//           initial: [name, email, office],
//         );
//         if (mounted && v != null) {
//           setState(() {
//             name = v[0];
//             email = v[1];
//             office = v[2];
//           });
//         }
//       },
//     ),
//     children: [
//       Container(
//         padding: const EdgeInsets.all(24),
//         decoration: BoxDecoration(
//           gradient: AppColors.cardGradient,
//           borderRadius: BorderRadius.circular(26),
//         ),
//         child: Column(
//           children: [
//             const CircleAvatar(
//               radius: 38,
//               child: Icon(Icons.person_rounded, size: 40),
//             ),
//             const SizedBox(height: 12),
//             Text(
//               name,
//               style: const TextStyle(
//                 color: AppColors.textOnPrimary,
//                 fontSize: 24,
//                 fontWeight: FontWeight.w800,
//               ),
//             ),
//             const Text(
//               'Assistant Professor • AIML',
//               style: TextStyle(color: AppColors.textOnPrimary),
//             ),
//           ],
//         ),
//       ),
//       const SectionHeader('Professional information'),
//       const WorkTile(
//         title: 'Employee ID',
//         subtitle: 'FAC-DEMO-001',
//         icon: Icons.badge_rounded,
//       ),
//       const WorkTile(
//         title: 'Qualification',
//         subtitle: 'M.Tech • Computer Engineering',
//         icon: Icons.school_rounded,
//       ),
//       const WorkTile(
//         title: 'Teaching responsibilities',
//         subtitle: 'Machine Learning, Python, Project mentoring',
//         icon: Icons.menu_book_rounded,
//       ),
//       WorkTile(
//         title: 'Institutional email',
//         subtitle: email,
//         icon: Icons.mail_rounded,
//       ),
//       WorkTile(
//         title: 'Office location',
//         subtitle: office,
//         icon: Icons.location_on_rounded,
//       ),
//       const LogoutButton(),
//     ],
//   );
// }

// class LogoutButton extends ConsumerWidget {
//   const LogoutButton({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final logoutProvider = ref.watch(firebaseAuthProvider);

//     return Material(
//       color: AppColors.errorSoft,
//       borderRadius: BorderRadius.circular(20),
//       child: InkWell(
//         borderRadius: BorderRadius.circular(20),
//         onTap: () async {
//           final SharedPreferences sharedPreferences =
//               await SharedPreferences.getInstance();

//           await logoutProvider.signOut();

//           await sharedPreferences.clear();

//           if (!context.mounted) return;

//           context.goNamed(RouteName.onboardingScreenName);
//         },
//         child: const SizedBox(
//           height: 56,
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(Icons.logout_rounded, color: AppColors.error),
//               SizedBox(width: 10),
//               Text(
//                 'Log out',
//                 style: TextStyle(
//                   color: AppColors.error,
//                   fontSize: 15.5,
//                   fontWeight: FontWeight.w800,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
