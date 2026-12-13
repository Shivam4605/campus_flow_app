// import 'package:flutter/material.dart';

// import '../../../../../core/constants/app_colors.dart';
// import '../loss_found_screen/loss_found_screen.dart';

// class ComplaintCategory {
//   const ComplaintCategory({
//     required this.title,
//     required this.subtitle,
//     required this.icon,
//     required this.color,
//     required this.bg,
//     required this.subTypes,
//     this.confidential = false,
//   });
//   final String title, subtitle;
//   final IconData icon;
//   final Color color, bg;
//   final List<String> subTypes;
//   final bool confidential;
// }

// const _categories = <ComplaintCategory>[
//   ComplaintCategory(
//     title: 'Department issue',
//     subtitle: 'Faculty, lectures, labs',
//     icon: Icons.account_balance_rounded,
//     color: AppColors.accent,
//     bg: AppColors.accentSoft,
//     subTypes: [
//       'Faculty behaviour',
//       'Teaching quality',
//       'Timetable clash',
//       'Lab facilities',
//       'Syllabus',
//     ],
//   ),
//   ComplaintCategory(
//     title: 'Administrative',
//     subtitle: 'Office, documents, ID',
//     icon: Icons.assignment_ind_rounded,
//     color: AppColors.secondary,
//     bg: AppColors.secondarySoft,
//     subTypes: [
//       'Certificates',
//       'ID card',
//       'Bonafide / TC',
//       'Office delay',
//       'Staff behaviour',
//     ],
//   ),
//   ComplaintCategory(
//     title: 'Classroom & infra',
//     subtitle: 'Projector, power, water',
//     icon: Icons.meeting_room_rounded,
//     color: AppColors.warning,
//     bg: AppColors.warningSoft,
//     subTypes: [
//       'Projector / AV',
//       'Electrical',
//       'Water supply',
//       'Furniture',
//       'Cleanliness',
//     ],
//   ),
//   ComplaintCategory(
//     title: 'Hostel',
//     subtitle: 'Room, mess, warden',
//     icon: Icons.apartment_rounded,
//     color: AppColors.pink,
//     bg: AppColors.pinkSoft,
//     subTypes: [
//       'Room maintenance',
//       'Mess food',
//       'Warden issue',
//       'Wi-Fi',
//       'Cleanliness',
//     ],
//   ),
//   ComplaintCategory(
//     title: 'Canteen',
//     subtitle: 'Food, hygiene, service',
//     icon: Icons.restaurant_rounded,
//     color: AppColors.success,
//     bg: AppColors.successSoft,
//     subTypes: ['Food quality', 'Hygiene', 'Pricing', 'Service'],
//   ),
//   ComplaintCategory(
//     title: 'Library',
//     subtitle: 'Books, seating, timing',
//     icon: Icons.local_library_rounded,
//     color: AppColors.secondary,
//     bg: AppColors.secondarySoft,
//     subTypes: ['Book unavailable', 'Seating', 'Timing', 'Staff behaviour'],
//   ),
//   ComplaintCategory(
//     title: 'Transport',
//     subtitle: 'Bus routes and timing',
//     icon: Icons.directions_bus_rounded,
//     color: AppColors.accent,
//     bg: AppColors.accentSoft,
//     subTypes: ['Bus delay', 'Route change', 'Driver behaviour', 'Overcrowding'],
//   ),
//   ComplaintCategory(
//     title: 'IT & Wi-Fi',
//     subtitle: 'Network, portal, login',
//     icon: Icons.wifi_rounded,
//     color: AppColors.highlight,
//     bg: AppColors.highlightSoft,
//     subTypes: [
//       'Wi-Fi not working',
//       'Portal issue',
//       'Login problem',
//       'Computer lab',
//     ],
//   ),
//   ComplaintCategory(
//     title: 'Fees & scholarship',
//     subtitle: 'Payments, refunds',
//     icon: Icons.payments_rounded,
//     color: AppColors.success,
//     bg: AppColors.successSoft,
//     subTypes: ['Payment failed', 'Refund', 'Scholarship delay', 'Receipt'],
//   ),
//   ComplaintCategory(
//     title: 'Safety & harassment',
//     subtitle: 'Confidential reporting',
//     icon: Icons.shield_rounded,
//     color: AppColors.error,
//     bg: AppColors.errorSoft,
//     subTypes: ['Ragging', 'Harassment', 'Bullying', 'Unsafe area'],
//     confidential: true,
//   ),
// ];

// class ComplaintsScreen extends StatelessWidget {
//   const ComplaintsScreen({super.key});

//   @override
//   Widget build(BuildContext context) => Scaffold(
//     backgroundColor: AppColors.background,
//     body: Stack(
//       children: [
//         const DecoratedBox(
//           decoration: BoxDecoration(gradient: AppColors.pageGradient),
//           child: SizedBox.expand(),
//         ),
//         const Positioned(
//           top: -70,
//           right: -60,
//           child: _Orb(240, AppColors.orbPurple),
//         ),
//         const Positioned(
//           top: 380,
//           left: -90,
//           child: _Orb(220, AppColors.orbCyan),
//         ),
//         SafeArea(
//           child: ListView(
//             padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
//             children: [
//               const ComplaintsHeader(),
//               const SizedBox(height: 20),
//               const LostItemBanner(),
//               const SizedBox(height: 26),
//               const _Title('Choose complaint type'),
//               GridView.builder(
//                 shrinkWrap: true,
//                 physics: const NeverScrollableScrollPhysics(),
//                 itemCount: _categories.length,
//                 gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: 2,
//                   mainAxisSpacing: 12,
//                   crossAxisSpacing: 12,
//                   childAspectRatio: 1.08,
//                 ),
//                 itemBuilder: (_, i) => CategoryCard(category: _categories[i]),
//               ),
//               const SizedBox(height: 26),
//               const _Title('My recent complaints'),
//               const RecentComplaintTile(
//                 Icons.electrical_services_rounded,
//                 'Projector not working',
//                 '#CMP-2041 • Classroom',
//                 'In progress',
//                 AppColors.accent,
//                 AppColors.accentSoft,
//               ),
//               const RecentComplaintTile(
//                 Icons.wifi_rounded,
//                 'Hostel Wi-Fi slow',
//                 '#CMP-2037 • IT & Wi-Fi',
//                 'Resolved',
//                 AppColors.success,
//                 AppColors.successSoft,
//               ),
//             ],
//           ),
//         ),
//       ],
//     ),
//   );
// }

// class ComplaintsHeader extends StatelessWidget {
//   const ComplaintsHeader({super.key});

//   @override
//   Widget build(BuildContext context) => Row(
//     children: [
//       _RoundButton(
//         Icons.arrow_back_ios_new_rounded,
//         () => Navigator.maybePop(context),
//       ),
//       const SizedBox(width: 14),
//       const Expanded(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               'Complaints',
//               style: TextStyle(
//                 color: AppColors.textPrimary,
//                 fontSize: 22,
//                 fontWeight: FontWeight.w800,
//               ),
//             ),
//             Text(
//               'Tell us what went wrong, we will fix it',
//               style: TextStyle(color: AppColors.textSecondary, fontSize: 12.5),
//             ),
//           ],
//         ),
//       ),
//       _RoundButton(Icons.history_rounded, () {}),
//     ],
//   );
// }

// class LostItemBanner extends StatelessWidget {
//   const LostItemBanner({super.key});

//   @override
//   Widget build(BuildContext context) => GestureDetector(
//     onTap: () => Navigator.push(
//       context,
//       MaterialPageRoute(builder: (_) => const LostFoundHubScreen()),
//     ),
//     child: Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         gradient: AppColors.cardGradient,
//         borderRadius: BorderRadius.circular(28),
//         boxShadow: const [
//           BoxShadow(
//             color: AppColors.shadowStrong,
//             blurRadius: 28,
//             offset: Offset(0, 14),
//           ),
//         ],
//       ),
//       child: Stack(
//         children: [
//           Positioned(
//             right: -50,
//             top: -60,
//             child: Container(
//               width: 150,
//               height: 150,
//               decoration: const BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: AppColors.onPrimaryFaint,
//               ),
//             ),
//           ),
//           Row(
//             children: [
//               Container(
//                 width: 64,
//                 height: 64,
//                 decoration: BoxDecoration(
//                   color: AppColors.onPrimaryFaint,
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 child: const Icon(
//                   Icons.travel_explore_rounded,
//                   color: AppColors.highlight,
//                   size: 32,
//                 ),
//               ),
//               const SizedBox(width: 16),
//               const Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Lost something?',
//                       style: TextStyle(
//                         color: AppColors.textOnPrimary,
//                         fontSize: 18,
//                         fontWeight: FontWeight.w800,
//                       ),
//                     ),
//                     SizedBox(height: 4),
//                     Text(
//                       'Report a lost item or find belongings other students have picked up.',
//                       style: TextStyle(
//                         color: AppColors.onPrimaryMuted,
//                         fontSize: 12.5,
//                         height: 1.4,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(width: 8),
//               Container(
//                 width: 38,
//                 height: 38,
//                 decoration: const BoxDecoration(
//                   color: AppColors.surface,
//                   shape: BoxShape.circle,
//                 ),
//                 child: const Icon(
//                   Icons.arrow_forward_rounded,
//                   size: 20,
//                   color: AppColors.primary,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     ),
//   );
// }

// class CategoryCard extends StatelessWidget {
//   const CategoryCard({super.key, required this.category});
//   final ComplaintCategory category;

//   @override
//   Widget build(BuildContext context) => Material(
//     color: AppColors.surface,
//     borderRadius: BorderRadius.circular(22),
//     child: InkWell(
//       borderRadius: BorderRadius.circular(22),
//       onTap: () => Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (_) => ComplaintFormScreen(category: category),
//         ),
//       ),
//       child: Container(
//         padding: const EdgeInsets.all(14),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(22),
//           border: Border.all(color: AppColors.divider),
//           boxShadow: const [
//             BoxShadow(
//               color: AppColors.cardShadow,
//               blurRadius: 18,
//               offset: Offset(0, 8),
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 _IconTile(category.icon, category.color, category.bg, size: 46),
//                 const Spacer(),
//                 if (category.confidential)
//                   const Icon(
//                     Icons.lock_rounded,
//                     size: 16,
//                     color: AppColors.error,
//                   ),
//               ],
//             ),
//             const Spacer(),
//             Text(
//               category.title,
//               style: const TextStyle(
//                 color: AppColors.textPrimary,
//                 fontSize: 14.5,
//                 fontWeight: FontWeight.w800,
//               ),
//             ),
//             const SizedBox(height: 2),
//             Text(
//               category.subtitle,
//               maxLines: 1,
//               overflow: TextOverflow.ellipsis,
//               style: const TextStyle(color: AppColors.textHint, fontSize: 12),
//             ),
//           ],
//         ),
//       ),
//     ),
//   );
// }

// class RecentComplaintTile extends StatelessWidget {
//   const RecentComplaintTile(
//     this.icon,
//     this.title,
//     this.meta,
//     this.status,
//     this.color,
//     this.bg, {
//     super.key,
//   });
//   final IconData icon;
//   final String title, meta, status;
//   final Color color, bg;

//   @override
//   Widget build(BuildContext context) => Container(
//     margin: const EdgeInsets.only(bottom: 10),
//     padding: const EdgeInsets.all(14),
//     decoration: BoxDecoration(
//       color: AppColors.surface,
//       borderRadius: BorderRadius.circular(20),
//       border: Border.all(color: AppColors.divider),
//       boxShadow: const [
//         BoxShadow(
//           color: AppColors.cardShadow,
//           blurRadius: 16,
//           offset: Offset(0, 6),
//         ),
//       ],
//     ),
//     child: Row(
//       children: [
//         _IconTile(icon, color, bg),
//         const SizedBox(width: 12),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 title,
//                 style: const TextStyle(
//                   color: AppColors.textPrimary,
//                   fontSize: 14.5,
//                   fontWeight: FontWeight.w700,
//                 ),
//               ),
//               const SizedBox(height: 3),
//               Text(
//                 meta,
//                 style: const TextStyle(
//                   color: AppColors.textHint,
//                   fontSize: 12.5,
//                 ),
//               ),
//             ],
//           ),
//         ),
//         Container(
//           padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//           decoration: BoxDecoration(
//             color: bg,
//             borderRadius: BorderRadius.circular(20),
//           ),
//           child: Text(
//             status,
//             style: TextStyle(
//               color: color,
//               fontSize: 11.5,
//               fontWeight: FontWeight.w700,
//             ),
//           ),
//         ),
//       ],
//     ),
//   );
// }

// /* ───────────────────── COMPLAINT FORM ───────────────────── */

// class ComplaintFormScreen extends StatefulWidget {
//   const ComplaintFormScreen({super.key, required this.category});
//   final ComplaintCategory category;

//   @override
//   State<ComplaintFormScreen> createState() => _ComplaintFormScreenState();
// }

// class _ComplaintFormScreenState extends State<ComplaintFormScreen> {
//   int _sub = 0;
//   int _priority = 1;
//   late bool _anonymous = widget.category.confidential;

//   @override
//   Widget build(BuildContext context) {
//     final c = widget.category;
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       body: DecoratedBox(
//         decoration: const BoxDecoration(gradient: AppColors.pageGradient),
//         child: SafeArea(
//           child: ListView(
//             padding: const EdgeInsets.fromLTRB(20, 12, 20, 30),
//             children: [
//               Row(
//                 children: [
//                   _RoundButton(
//                     Icons.arrow_back_ios_new_rounded,
//                     () => Navigator.maybePop(context),
//                   ),
//                   const SizedBox(width: 14),
//                   const Text(
//                     'New complaint',
//                     style: TextStyle(
//                       color: AppColors.textPrimary,
//                       fontSize: 22,
//                       fontWeight: FontWeight.w800,
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 18),
//               SelectedCategoryCard(category: c),
//               if (c.confidential) ...[
//                 const SizedBox(height: 12),
//                 const ConfidentialNote(),
//               ],
//               const SizedBox(height: 20),
//               // const FormLabel('What is it about?'),
//               Wrap(
//                 spacing: 8,
//                 runSpacing: 8,
//                 children: List.generate(
//                   c.subTypes.length,
//                   (i) => SubTypeChip(
//                     label: c.subTypes[i],
//                     selected: _sub == i,
//                     color: c.color,
//                     onTap: () => setState(() => _sub = i),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 18),
//               const FormLabel('Complaint title'),
//               const FormField2(
//                 hint: 'Short summary of the problem',
//                 icon: Icons.title_rounded,
//               ),
//               const SizedBox(height: 16),
//               const FormLabel('Location / department'),
//               const FormField2(
//                 hint: 'e.g. Room 204, CSE Block',
//                 icon: Icons.place_rounded,
//               ),
//               const SizedBox(height: 16),
//               const FormLabel('Describe the problem'),
//               const FormField2(
//                 hint: 'Explain what happened, when it started and who is affected',
//                 icon: Icons.notes_rounded,
//                 lines: 5,
//               ),
//               const SizedBox(height: 16),
//               const FormLabel('Attach evidence (optional)'),
//               const PhotoPicker(),
//               const SizedBox(height: 18),
//               const FormLabel('Priority'),
//               SegmentTabs(
//                 labels: const ['Low', 'Medium', 'High'],
//                 selected: _priority,
//                 onChanged: (i) => setState(() => _priority = i),
//               ),
//               const SizedBox(height: 16),
//               AnonymousTile(
//                 value: _anonymous,
//                 onChanged: (v) => setState(() => _anonymous = v),
//               ),
//               const SizedBox(height: 24),
//               GradientButton(
//                 label: 'Submit complaint',
//                 icon: Icons.send_rounded,
//                 onTap: () async {
//                   await showModalBottomSheet(
//                     context: context,
//                     backgroundColor: Colors.transparent,
//                     builder: (_) => const ComplaintSuccessSheet(),
//                   );
//                   if (mounted) Navigator.pop(context);
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class SelectedCategoryCard extends StatelessWidget {
//   const SelectedCategoryCard({super.key, required this.category});
//   final ComplaintCategory category;

//   @override
//   Widget build(BuildContext context) => Container(
//     padding: const EdgeInsets.all(16),
//     decoration: BoxDecoration(
//       gradient: AppColors.heroGradient,
//       borderRadius: BorderRadius.circular(22),
//       border: Border.all(color: AppColors.border),
//     ),
//     child: Row(
//       children: [
//         _IconTile(category.icon, category.color, AppColors.surface, size: 52),
//         const SizedBox(width: 14),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 category.title,
//                 style: const TextStyle(
//                   color: AppColors.textPrimary,
//                   fontSize: 17,
//                   fontWeight: FontWeight.w800,
//                 ),
//               ),
//               const SizedBox(height: 2),
//               Text(
//                 category.subtitle,
//                 style: const TextStyle(
//                   color: AppColors.textSecondary,
//                   fontSize: 12.5,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     ),
//   );
// }

// class ConfidentialNote extends StatelessWidget {
//   const ConfidentialNote({super.key});

//   @override
//   Widget build(BuildContext context) => Container(
//     padding: const EdgeInsets.all(14),
//     decoration: BoxDecoration(
//       color: AppColors.errorSoft,
//       borderRadius: BorderRadius.circular(18),
//     ),
//     child: const Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Icon(Icons.lock_rounded, size: 18, color: AppColors.error),
//         SizedBox(width: 10),
//         Expanded(
//           child: Text(
//             'This report is confidential and goes only to the safety committee. You can stay anonymous.',
//             style: TextStyle(
//               color: AppColors.textSecondary,
//               fontSize: 12.5,
//               height: 1.45,
//             ),
//           ),
//         ),
//       ],
//     ),
//   );
// }

// class SubTypeChip extends StatelessWidget {
//   const SubTypeChip({
//     super.key,
//     required this.label,
//     required this.selected,
//     required this.color,
//     required this.onTap,
//   });
//   final String label;
//   final bool selected;
//   final Color color;
//   final VoidCallback onTap;

//   @override
//   Widget build(BuildContext context) => GestureDetector(
//     onTap: onTap,
//     child: AnimatedContainer(
//       duration: const Duration(milliseconds: 200),
//       padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
//       decoration: BoxDecoration(
//         color: selected ? color : AppColors.surface,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: selected ? color : AppColors.border),
//       ),
//       child: Text(
//         label,
//         style: TextStyle(
//           color: selected ? AppColors.textOnPrimary : AppColors.textSecondary,
//           fontSize: 13,
//           fontWeight: FontWeight.w700,
//         ),
//       ),
//     ),
//   );
// }

// class AnonymousTile extends StatelessWidget {
//   const AnonymousTile({
//     super.key,
//     required this.value,
//     required this.onChanged,
//   });
//   final bool value;
//   final ValueChanged<bool> onChanged;

//   @override
//   Widget build(BuildContext context) => Container(
//     padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
//     decoration: BoxDecoration(
//       color: AppColors.surface,
//       borderRadius: BorderRadius.circular(20),
//       border: Border.all(color: AppColors.divider),
//     ),
//     child: Row(
//       children: [
//         const _IconTile(
//           Icons.visibility_off_rounded,
//           AppColors.secondary,
//           AppColors.secondarySoft,
//           size: 40,
//         ),
//         const SizedBox(width: 12),
//         const Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 'Submit anonymously',
//                 style: TextStyle(
//                   color: AppColors.textPrimary,
//                   fontSize: 14.5,
//                   fontWeight: FontWeight.w700,
//                 ),
//               ),
//               Text(
//                 'Your name stays hidden',
//                 style: TextStyle(color: AppColors.textHint, fontSize: 12),
//               ),
//             ],
//           ),
//         ),
//         Switch(
//           value: value,
//           activeColor: AppColors.textOnPrimary,
//           activeTrackColor: AppColors.accent,
//           inactiveTrackColor: AppColors.divider,
//           inactiveThumbColor: AppColors.surface,
//           trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
//           onChanged: onChanged,
//         ),
//       ],
//     ),
//   );
// }

// class ComplaintSuccessSheet extends StatelessWidget {
//   const ComplaintSuccessSheet({super.key});

//   @override
//   Widget build(BuildContext context) => Container(
//     margin: const EdgeInsets.all(14),
//     padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
//     decoration: BoxDecoration(
//       color: AppColors.surface,
//       borderRadius: BorderRadius.circular(32),
//     ),
//     child: Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         const _IconTile(
//           Icons.check_circle_rounded,
//           AppColors.success,
//           AppColors.successSoft,
//           size: 76,
//         ),
//         const SizedBox(height: 16),
//         const Text(
//           'Complaint submitted',
//           style: TextStyle(
//             color: AppColors.textPrimary,
//             fontSize: 20,
//             fontWeight: FontWeight.w800,
//           ),
//         ),
//         const SizedBox(height: 6),
//         const Text(
//           'Your complaint ID is #CMP-2042.\nYou can track its status anytime.',
//           textAlign: TextAlign.center,
//           style: TextStyle(
//             color: AppColors.textSecondary,
//             fontSize: 13.5,
//             height: 1.45,
//           ),
//         ),
//         const SizedBox(height: 22),
//         GradientButton(
//           label: 'Done',
//           icon: Icons.done_rounded,
//           onTap: () => Navigator.pop(context),
//         ),
//       ],
//     ),
//   );
// }

// /* ───────────────────── SHARED ───────────────────── */

// class _Title extends StatelessWidget {
//   const _Title(this.text);
//   final String text;

//   @override
//   Widget build(BuildContext context) => Padding(
//     padding: const EdgeInsets.only(bottom: 14),
//     child: Text(
//       text,
//       style: const TextStyle(
//         color: AppColors.textPrimary,
//         fontSize: 18,
//         fontWeight: FontWeight.w800,
//       ),
//     ),
//   );
// }

// class _RoundButton extends StatelessWidget {
//   const _RoundButton(this.icon, this.onTap);
//   final IconData icon;
//   final VoidCallback onTap;

//   @override
//   Widget build(BuildContext context) => GestureDetector(
//     onTap: onTap,
//     child: Container(
//       width: 44,
//       height: 44,
//       decoration: BoxDecoration(
//         color: AppColors.glass,
//         shape: BoxShape.circle,
//         border: Border.all(color: AppColors.glassBorder),
//         boxShadow: const [
//           BoxShadow(
//             color: AppColors.cardShadow,
//             blurRadius: 14,
//             offset: Offset(0, 6),
//           ),
//         ],
//       ),
//       child: Icon(icon, size: 19, color: AppColors.primary),
//     ),
//   );
// }

// class _IconTile extends StatelessWidget {
//   const _IconTile(this.icon, this.color, this.bg, {this.size = 46});
//   final IconData icon;
//   final Color color, bg;
//   final double size;

//   @override
//   Widget build(BuildContext context) => Container(
//     width: size,
//     height: size,
//     decoration: BoxDecoration(
//       color: bg,
//       borderRadius: BorderRadius.circular(size * 0.3),
//     ),
//     child: Icon(icon, color: color, size: size * 0.5),
//   );
// }

// class _Orb extends StatelessWidget {
//   const _Orb(this.size, this.color);
//   final double size;
//   final Color color;

//   @override
//   Widget build(BuildContext context) => Container(
//     width: size,
//     height: size,
//     decoration: BoxDecoration(
//       shape: BoxShape.circle,
//       gradient: RadialGradient(colors: [color, Colors.transparent]),
//     ),
//   );
// }

import 'package:flutter/material.dart';

import '../../../../../core/constants/app_colors.dart';
import '../loss_found_screen/loss_found_screen.dart';

class ComplaintCategory {
  const ComplaintCategory({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.bg,
    required this.subTypes,
    this.confidential = false,
  });
  final String title, subtitle;
  final IconData icon;
  final Color color, bg;
  final List<String> subTypes;
  final bool confidential;
}

const _categories = <ComplaintCategory>[
  ComplaintCategory(
    title: 'Department issue',
    subtitle: 'Faculty, lectures, labs',
    icon: Icons.account_balance_rounded,
    color: AppColors.accent,
    bg: AppColors.accentSoft,
    subTypes: [
      'Faculty behaviour',
      'Teaching quality',
      'Timetable clash',
      'Lab facilities',
      'Syllabus',
    ],
  ),
  ComplaintCategory(
    title: 'Administrative',
    subtitle: 'Office, documents, ID',
    icon: Icons.assignment_ind_rounded,
    color: AppColors.secondary,
    bg: AppColors.secondarySoft,
    subTypes: [
      'Certificates',
      'ID card',
      'Bonafide / TC',
      'Office delay',
      'Staff behaviour',
    ],
  ),
  ComplaintCategory(
    title: 'Classroom & infra',
    subtitle: 'Projector, power, water',
    icon: Icons.meeting_room_rounded,
    color: AppColors.warning,
    bg: AppColors.warningSoft,
    subTypes: [
      'Projector / AV',
      'Electrical',
      'Water supply',
      'Furniture',
      'Cleanliness',
    ],
  ),
  ComplaintCategory(
    title: 'Hostel',
    subtitle: 'Room, mess, warden',
    icon: Icons.apartment_rounded,
    color: AppColors.pink,
    bg: AppColors.pinkSoft,
    subTypes: [
      'Room maintenance',
      'Mess food',
      'Warden issue',
      'Wi-Fi',
      'Cleanliness',
    ],
  ),
  ComplaintCategory(
    title: 'Canteen',
    subtitle: 'Food, hygiene, service',
    icon: Icons.restaurant_rounded,
    color: AppColors.success,
    bg: AppColors.successSoft,
    subTypes: ['Food quality', 'Hygiene', 'Pricing', 'Service'],
  ),
  ComplaintCategory(
    title: 'Library',
    subtitle: 'Books, seating, timing',
    icon: Icons.local_library_rounded,
    color: AppColors.secondary,
    bg: AppColors.secondarySoft,
    subTypes: ['Book unavailable', 'Seating', 'Timing', 'Staff behaviour'],
  ),
  ComplaintCategory(
    title: 'Transport',
    subtitle: 'Bus routes and timing',
    icon: Icons.directions_bus_rounded,
    color: AppColors.accent,
    bg: AppColors.accentSoft,
    subTypes: ['Bus delay', 'Route change', 'Driver behaviour', 'Overcrowding'],
  ),
  ComplaintCategory(
    title: 'IT & Wi-Fi',
    subtitle: 'Network, portal, login',
    icon: Icons.wifi_rounded,
    color: AppColors.highlight,
    bg: AppColors.highlightSoft,
    subTypes: [
      'Wi-Fi not working',
      'Portal issue',
      'Login problem',
      'Computer lab',
    ],
  ),
  ComplaintCategory(
    title: 'Fees & scholarship',
    subtitle: 'Payments, refunds',
    icon: Icons.payments_rounded,
    color: AppColors.success,
    bg: AppColors.successSoft,
    subTypes: ['Payment failed', 'Refund', 'Scholarship delay', 'Receipt'],
  ),
  ComplaintCategory(
    title: 'Safety & harassment',
    subtitle: 'Confidential reporting',
    icon: Icons.shield_rounded,
    color: AppColors.error,
    bg: AppColors.errorSoft,
    subTypes: ['Ragging', 'Harassment', 'Bullying', 'Unsafe area'],
    confidential: true,
  ),
];

/* ───────────────────── COMPLAINTS HUB ───────────────────── */

class ComplaintsScreen extends StatelessWidget {
  const ComplaintsScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.background,
    body: Stack(
      children: [
        const DecoratedBox(
          decoration: BoxDecoration(gradient: AppColors.pageGradient),
          child: SizedBox.expand(),
        ),
        const Positioned(
          top: -70,
          right: -60,
          child: _Orb(240, AppColors.orbPurple),
        ),
        const Positioned(
          top: 380,
          left: -90,
          child: _Orb(220, AppColors.orbCyan),
        ),
        SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
            children: [
              const ComplaintsHeader(),
              const SizedBox(height: 20),
              const LostFoundSection(),
              const SizedBox(height: 26),
              const _Title('Choose complaint type'),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _categories.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.08,
                ),
                itemBuilder: (_, i) => CategoryCard(category: _categories[i]),
              ),
              const SizedBox(height: 26),
              const _Title('My recent complaints'),
              const RecentComplaintTile(
                Icons.electrical_services_rounded,
                'Projector not working',
                '#CMP-2041 • Classroom',
                'In progress',
                AppColors.accent,
                AppColors.accentSoft,
              ),
              const RecentComplaintTile(
                Icons.wifi_rounded,
                'Hostel Wi-Fi slow',
                '#CMP-2037 • IT & Wi-Fi',
                'Resolved',
                AppColors.success,
                AppColors.successSoft,
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class ComplaintsHeader extends StatelessWidget {
  const ComplaintsHeader({super.key});

  @override
  Widget build(BuildContext context) => Row(
    children: [
      _RoundButton(
        Icons.arrow_back_ios_new_rounded,
        () => Navigator.maybePop(context),
      ),
      const SizedBox(width: 14),
      const Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Complaints',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 22,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              'Tell us what went wrong, we will fix it',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 12.5),
            ),
          ],
        ),
      ),
      _RoundButton(Icons.history_rounded, () {}),
    ],
  );
}

class LostFoundSection extends StatelessWidget {
  const LostFoundSection({super.key});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          const Text(
            'Lost & Found',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          const Spacer(),
          GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const LostFoundHubScreen()),
            ),
            child: const Text(
              'Open hub',
              style: TextStyle(
                color: AppColors.accent,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
      const SizedBox(height: 14),
      const Row(
        children: [
          Expanded(
            child: LostFoundActionCard(
              isFound: false,
              title: 'I lost\nsomething',
              subtitle: 'Report lost item',
              icon: Icons.search_rounded,
              colors: [AppColors.error, AppColors.pink],
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: LostFoundActionCard(
              isFound: true,
              title: 'I found\nsomething',
              subtitle: 'Return it to owner',
              icon: Icons.volunteer_activism_rounded,
              colors: [AppColors.success, AppColors.highlight],
            ),
          ),
        ],
      ),
      const SizedBox(height: 12),
      const MatchesStrip(),
    ],
  );
}

class LostFoundActionCard extends StatelessWidget {
  const LostFoundActionCard({
    super.key,
    required this.isFound,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.colors,
  });
  final bool isFound;
  final String title, subtitle;
  final IconData icon;
  final List<Color> colors;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: () => Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ReportFormScreen(isFound: isFound)),
    ),
    child: Container(
      height: 150,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadowSoft,
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -30,
            top: -30,
            child: Container(
              width: 90,
              height: 90,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.onPrimaryFaint,
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: colors.first, size: 22),
              ),
              const Spacer(),
              Text(
                title,
                style: const TextStyle(
                  color: AppColors.textOnPrimary,
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  height: 1.15,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: const TextStyle(
                  color: AppColors.onPrimaryMuted,
                  fontSize: 11.5,
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

class MatchesStrip extends StatelessWidget {
  const MatchesStrip({super.key});

  @override
  Widget build(BuildContext context) => Material(
    color: AppColors.surface,
    borderRadius: BorderRadius.circular(22),
    child: InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const LostFoundHubScreen()),
      ),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: AppColors.divider),
          boxShadow: const [
            BoxShadow(
              color: AppColors.cardShadow,
              blurRadius: 16,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            const _IconTile(
              Icons.auto_awesome_rounded,
              AppColors.secondary,
              AppColors.secondarySoft,
              size: 46,
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '2 smart matches found',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 14.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Connect with the finder or owner',
                    style: TextStyle(color: AppColors.textHint, fontSize: 12.5),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
              decoration: BoxDecoration(
                gradient: AppColors.accentGradient,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'NEW',
                style: TextStyle(
                  color: AppColors.textOnPrimary,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(width: 6),
            const Icon(Icons.chevron_right_rounded, color: AppColors.textHint),
          ],
        ),
      ),
    ),
  );
}

class CategoryCard extends StatelessWidget {
  const CategoryCard({super.key, required this.category});
  final ComplaintCategory category;

  @override
  Widget build(BuildContext context) => Material(
    color: AppColors.surface,
    borderRadius: BorderRadius.circular(22),
    child: InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ComplaintFormScreen(category: category),
        ),
      ),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: AppColors.divider),
          boxShadow: const [
            BoxShadow(
              color: AppColors.cardShadow,
              blurRadius: 18,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _IconTile(category.icon, category.color, category.bg, size: 46),
                const Spacer(),
                if (category.confidential)
                  const Icon(
                    Icons.lock_rounded,
                    size: 16,
                    color: AppColors.error,
                  ),
              ],
            ),
            const Spacer(),
            Text(
              category.title,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 14.5,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              category.subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: AppColors.textHint, fontSize: 12),
            ),
          ],
        ),
      ),
    ),
  );
}

class RecentComplaintTile extends StatelessWidget {
  const RecentComplaintTile(
    this.icon,
    this.title,
    this.meta,
    this.status,
    this.color,
    this.bg, {
    super.key,
  });
  final IconData icon;
  final String title, meta, status;
  final Color color, bg;

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 10),
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: AppColors.divider),
      boxShadow: const [
        BoxShadow(
          color: AppColors.cardShadow,
          blurRadius: 16,
          offset: Offset(0, 6),
        ),
      ],
    ),
    child: Row(
      children: [
        _IconTile(icon, color, bg),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                meta,
                style: const TextStyle(
                  color: AppColors.textHint,
                  fontSize: 12.5,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            status,
            style: TextStyle(
              color: color,
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    ),
  );
}

/* ───────────────────── COMPLAINT FORM ───────────────────── */

class ComplaintFormScreen extends StatefulWidget {
  const ComplaintFormScreen({super.key, required this.category});
  final ComplaintCategory category;

  @override
  State<ComplaintFormScreen> createState() => _ComplaintFormScreenState();
}

class _ComplaintFormScreenState extends State<ComplaintFormScreen> {
  int _sub = 0;
  int _priority = 1;
  late bool _anonymous = widget.category.confidential;

  @override
  Widget build(BuildContext context) {
    final c = widget.category;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: DecoratedBox(
        decoration: const BoxDecoration(gradient: AppColors.pageGradient),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 30),
            children: [
              Row(
                children: [
                  _RoundButton(
                    Icons.arrow_back_ios_new_rounded,
                    () => Navigator.maybePop(context),
                  ),
                  const SizedBox(width: 14),
                  const Text(
                    'New complaint',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              SelectedCategoryCard(category: c),
              if (c.confidential) ...[
                const SizedBox(height: 12),
                const ConfidentialNote(),
              ],
              const SizedBox(height: 20),
              // const _Label('What is it about?'),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: List.generate(
                  c.subTypes.length,
                  (i) => SubTypeChip(
                    label: c.subTypes[i],
                    selected: _sub == i,
                    color: c.color,
                    onTap: () => setState(() => _sub = i),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              const _Label('Complaint title'),
              const _Field(
                hint: 'Short summary of the problem',
                icon: Icons.title_rounded,
              ),
              const SizedBox(height: 16),
              const _Label('Location / department'),
              const _Field(
                hint: 'e.g. Room 204, CSE Block',
                icon: Icons.place_rounded,
              ),
              const SizedBox(height: 16),
              const _Label('Describe the problem'),
              const _Field(
                hint: 'Explain what happened, when it started and who is affected',
                icon: Icons.notes_rounded,
                lines: 5,
              ),
              const SizedBox(height: 16),
              const _Label('Attach evidence (optional)'),
              const _PhotoBox(),
              const SizedBox(height: 18),
              const _Label('Priority'),
              _SegTabs(
                labels: const ['Low', 'Medium', 'High'],
                selected: _priority,
                onChanged: (i) => setState(() => _priority = i),
              ),
              const SizedBox(height: 16),
              AnonymousTile(
                value: _anonymous,
                onChanged: (v) => setState(() => _anonymous = v),
              ),
              const SizedBox(height: 24),
              _GradBtn(
                label: 'Submit complaint',
                icon: Icons.send_rounded,
                onTap: () async {
                  await showModalBottomSheet(
                    context: context,
                    backgroundColor: Colors.transparent,
                    builder: (_) => const ComplaintSuccessSheet(),
                  );
                  if (mounted) Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SelectedCategoryCard extends StatelessWidget {
  const SelectedCategoryCard({super.key, required this.category});
  final ComplaintCategory category;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      gradient: AppColors.heroGradient,
      borderRadius: BorderRadius.circular(22),
      border: Border.all(color: AppColors.border),
    ),
    child: Row(
      children: [
        _IconTile(category.icon, category.color, AppColors.surface, size: 52),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                category.title,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                category.subtitle,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12.5,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class ConfidentialNote extends StatelessWidget {
  const ConfidentialNote({super.key});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: AppColors.errorSoft,
      borderRadius: BorderRadius.circular(18),
    ),
    child: const Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.lock_rounded, size: 18, color: AppColors.error),
        SizedBox(width: 10),
        Expanded(
          child: Text(
            'This report is confidential and goes only to the safety committee. You can stay anonymous.',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12.5,
              height: 1.45,
            ),
          ),
        ),
      ],
    ),
  );
}

class SubTypeChip extends StatelessWidget {
  const SubTypeChip({
    super.key,
    required this.label,
    required this.selected,
    required this.color,
    required this.onTap,
  });
  final String label;
  final bool selected;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: selected ? color : AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: selected ? color : AppColors.border),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: selected ? AppColors.textOnPrimary : AppColors.textSecondary,
          fontSize: 13,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
  );
}

class AnonymousTile extends StatelessWidget {
  const AnonymousTile({
    super.key,
    required this.value,
    required this.onChanged,
  });
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
    decoration: BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: AppColors.divider),
    ),
    child: Row(
      children: [
        const _IconTile(
          Icons.visibility_off_rounded,
          AppColors.secondary,
          AppColors.secondarySoft,
          size: 40,
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Submit anonymously',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                'Your name stays hidden',
                style: TextStyle(color: AppColors.textHint, fontSize: 12),
              ),
            ],
          ),
        ),
        Switch(
          value: value,
          activeColor: AppColors.textOnPrimary,
          activeTrackColor: AppColors.accent,
          inactiveTrackColor: AppColors.divider,
          inactiveThumbColor: AppColors.surface,
          trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
          onChanged: onChanged,
        ),
      ],
    ),
  );
}

class ComplaintSuccessSheet extends StatelessWidget {
  const ComplaintSuccessSheet({super.key});

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.all(14),
    padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
    decoration: BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(32),
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const _IconTile(
          Icons.check_circle_rounded,
          AppColors.success,
          AppColors.successSoft,
          size: 76,
        ),
        const SizedBox(height: 16),
        const Text(
          'Complaint submitted',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Your complaint ID is #CMP-2042.\nYou can track its status anytime.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 13.5,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 22),
        _GradBtn(
          label: 'Done',
          icon: Icons.done_rounded,
          onTap: () => Navigator.pop(context),
        ),
      ],
    ),
  );
}

/* ───────────────────── SHARED ───────────────────── */

class _Title extends StatelessWidget {
  const _Title(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: Text(
      text,
      style: const TextStyle(
        color: AppColors.textPrimary,
        fontSize: 18,
        fontWeight: FontWeight.w800,
      ),
    ),
  );
}

class _RoundButton extends StatelessWidget {
  const _RoundButton(this.icon, this.onTap);
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: AppColors.glass,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.glassBorder),
        boxShadow: const [
          BoxShadow(
            color: AppColors.cardShadow,
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Icon(icon, size: 19, color: AppColors.primary),
    ),
  );
}

class _IconTile extends StatelessWidget {
  const _IconTile(this.icon, this.color, this.bg, {this.size = 46});
  final IconData icon;
  final Color color, bg;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(size * 0.3),
    ),
    child: Icon(icon, color: color, size: size * 0.5),
  );
}

class _Orb extends StatelessWidget {
  const _Orb(this.size, this.color);
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      gradient: RadialGradient(colors: [color, Colors.transparent]),
    ),
  );
}

class _Label extends StatelessWidget {
  const _Label(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8, left: 2),
    child: Text(
      text,
      style: const TextStyle(
        color: AppColors.textSecondary,
        fontSize: 13,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}

class _Field extends StatelessWidget {
  const _Field({required this.hint, required this.icon, this.lines = 1});
  final String hint;
  final IconData icon;
  final int lines;

  @override
  Widget build(BuildContext context) => TextField(
    maxLines: lines,
    style: const TextStyle(
      color: AppColors.textPrimary,
      fontSize: 14.5,
      fontWeight: FontWeight.w600,
    ),
    decoration: InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: AppColors.textHint, fontSize: 14),
      prefixIcon: Padding(
        padding: EdgeInsets.only(bottom: (lines - 1) * 22.0),
        child: Icon(icon, color: AppColors.textHint, size: 20),
      ),
      filled: true,
      fillColor: AppColors.surface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: AppColors.accent, width: 1.6),
      ),
    ),
  );
}

class _PhotoBox extends StatelessWidget {
  const _PhotoBox();

  @override
  Widget build(BuildContext context) => Container(
    height: 130,
    decoration: BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(24),
      border: Border.all(color: AppColors.border, width: 1.5),
    ),
    child: const Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _IconTile(
          Icons.add_a_photo_rounded,
          AppColors.accent,
          AppColors.accentSoft,
          size: 52,
        ),
        SizedBox(height: 8),
        Text(
          'Add photo',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 14,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    ),
  );
}

class _SegTabs extends StatelessWidget {
  const _SegTabs({
    required this.labels,
    required this.selected,
    required this.onChanged,
  });
  final List<String> labels;
  final int selected;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(5),
    decoration: BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: AppColors.border),
    ),
    child: Row(
      children: List.generate(labels.length, (i) {
        final on = i == selected;
        return Expanded(
          child: GestureDetector(
            onTap: () => onChanged(i),
            behavior: HitTestBehavior.opaque,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              padding: const EdgeInsets.symmetric(vertical: 11),
              decoration: BoxDecoration(
                gradient: on ? AppColors.primaryGradient : null,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Center(
                child: Text(
                  labels[i],
                  style: TextStyle(
                    color: on
                        ? AppColors.textOnPrimary
                        : AppColors.textSecondary,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        );
      }),
    ),
  );
}

class _GradBtn extends StatelessWidget {
  const _GradBtn({
    required this.label,
    required this.icon,
    required this.onTap,
  });
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Container(
    height: 54,
    decoration: BoxDecoration(
      gradient: AppColors.primaryGradient,
      borderRadius: BorderRadius.circular(18),
      boxShadow: const [
        BoxShadow(
          color: AppColors.shadowSoft,
          blurRadius: 18,
          offset: Offset(0, 8),
        ),
      ],
    ),
    child: Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: AppColors.textOnPrimary, size: 19),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                color: AppColors.textOnPrimary,
                fontSize: 15,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
