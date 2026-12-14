// import 'package:flutter/material.dart';

// import '../../../../../core/constants/app_colors.dart';
// import '../../models/lost_found_item_model.dart';

// enum ItemType { lost, found }

// const _categories = [
//   'All',
//   'Phones',
//   'ID Cards',
//   'Bags',
//   'Keys',
//   'Books',
//   'Wallets',
// ];

// const _items = <LostFoundItem>[
//   LostFoundItem(
//     title: 'iPhone 13 (Blue)',
//     category: 'Phones',
//     type: ItemType.found,
//     icon: Icons.smartphone_rounded,
//     location: 'Library, 2nd floor',
//     time: 'Today, 10:30 AM',
//     name: 'Riya Patel',
//     phone: '+91 98765 11111',
//     dept: 'B.Tech IT • Sem 3',
//     description: 'Blue iPhone with a clear case. Found on the reading table near the window.',
//     keptAt: 'With the finder',
//   ),
//   LostFoundItem(
//     title: 'Student ID Card',
//     category: 'ID Cards',
//     type: ItemType.lost,
//     icon: Icons.badge_rounded,
//     location: 'Canteen',
//     time: 'Yesterday, 1:15 PM',
//     name: 'Karan Mehta',
//     phone: '+91 98765 22222',
//     dept: 'B.Tech CSE • Sem 5',
//     description:
//         'ID card of Karan Mehta in a black lanyard. Lost during lunch break.',
//     keptAt: 'Last seen near the canteen',
//   ),
//   LostFoundItem(
//     title: 'Black Backpack',
//     category: 'Bags',
//     type: ItemType.found,
//     icon: Icons.backpack_rounded,
//     location: 'Room 204',
//     time: 'Today, 09:05 AM',
//     name: 'Sneha Joshi',
//     phone: '+91 98765 33333',
//     dept: 'B.Tech ECE • Sem 5',
//     description: 'Black backpack with a laptop sleeve inside. Found under the last bench.',
//     keptAt: 'Security desk',
//   ),
//   LostFoundItem(
//     title: 'Hostel Room Keys',
//     category: 'Keys',
//     type: ItemType.lost,
//     icon: Icons.vpn_key_rounded,
//     location: 'Sports ground',
//     time: '2 days ago',
//     name: 'Aman Verma',
//     phone: '+91 98765 44444',
//     dept: 'B.Tech ME • Sem 3',
//     description: 'Three keys on a red keychain with a football charm.',
//     keptAt: 'Last seen near the sports ground',
//   ),
//   LostFoundItem(
//     title: 'DBMS Textbook',
//     category: 'Books',
//     type: ItemType.found,
//     icon: Icons.menu_book_rounded,
//     location: 'Lab 3',
//     time: 'Yesterday, 4:40 PM',
//     name: 'Priya Nair',
//     phone: '+91 98765 55555',
//     dept: 'B.Tech CSE • Sem 5',
//     description: 'DBMS textbook with a name written on the first page.',
//     keptAt: 'Lab 3 faculty desk',
//   ),
//   LostFoundItem(
//     title: 'Brown Leather Wallet',
//     category: 'Wallets',
//     type: ItemType.found,
//     icon: Icons.account_balance_wallet_rounded,
//     location: 'Main gate',
//     time: '3 days ago',
//     name: 'Rahul Singh',
//     phone: '+91 98765 66666',
//     dept: 'B.Tech Civil • Sem 7',
//     description: 'Brown wallet with cards inside. Handed over to security.',
//     keptAt: 'Security desk',
//   ),
// ];

// class LostFoundScreen extends StatefulWidget {
//   const LostFoundScreen({super.key});

//   @override
//   State<LostFoundScreen> createState() => _LostFoundScreenState();
// }

// class _LostFoundScreenState extends State<LostFoundScreen> {
//   int _tab = 0;
//   int _cat = 0;

//   @override
//   Widget build(BuildContext context) {
//     final visible = _items.where((e) {
//       final tabOk =
//           _tab == 0 ||
//           (_tab == 1 && e.type == ItemType.found) ||
//           (_tab == 2 && e.type == ItemType.lost);
//       final catOk = _cat == 0 || e.category == _categories[_cat];
//       return tabOk && catOk;
//     }).toList();

//     return Scaffold(
//       backgroundColor: AppColors.background,
//       floatingActionButton: const ReportFab(),
//       body: Stack(
//         children: [
//           const DecoratedBox(
//             decoration: BoxDecoration(gradient: AppColors.pageGradient),
//             child: SizedBox.expand(),
//           ),
//           const Positioned(
//             top: -70,
//             right: -60,
//             child: _Orb(240, AppColors.orbPurple),
//           ),
//           const Positioned(
//             bottom: 80,
//             left: -90,
//             child: _Orb(220, AppColors.orbCyan),
//           ),
//           SafeArea(
//             child: Column(
//               children: [
//                 const LostFoundHeader(),
//                 const SizedBox(height: 16),
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 20),
//                   child: SegmentTabs(
//                     labels: const ['All', 'Found', 'Lost'],
//                     selected: _tab,
//                     onChanged: (i) => setState(() => _tab = i),
//                   ),
//                 ),
//                 const SizedBox(height: 14),
//                 CategoryChips(
//                   selected: _cat,
//                   onChanged: (i) => setState(() => _cat = i),
//                 ),
//                 const SizedBox(height: 10),
//                 Expanded(
//                   child: visible.isEmpty
//                       ? const EmptyState()
//                       : ListView.separated(
//                           padding: const EdgeInsets.fromLTRB(20, 8, 20, 110),
//                           itemCount: visible.length,
//                           separatorBuilder: (_, _) =>
//                               const SizedBox(height: 12),
//                           itemBuilder: (_, i) => ItemCard(item: visible[i]),
//                         ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class LostFoundHeader extends StatelessWidget {
//   const LostFoundHeader({super.key});

//   @override
//   Widget build(BuildContext context) => Padding(
//     padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
//     child: Row(
//       children: [
//         _RoundButton(
//           Icons.arrow_back_ios_new_rounded,
//           () => Navigator.maybePop(context),
//         ),
//         const SizedBox(width: 14),
//         const Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 'Lost & Found',
//                 style: TextStyle(
//                   color: AppColors.textPrimary,
//                   fontSize: 22,
//                   fontWeight: FontWeight.w800,
//                 ),
//               ),
//               Text(
//                 'Help each other get belongings back',
//                 style: TextStyle(
//                   color: AppColors.textSecondary,
//                   fontSize: 12.5,
//                 ),
//               ),
//             ],
//           ),
//         ),
//         _RoundButton(Icons.search_rounded, () {}),
//       ],
//     ),
//   );
// }

// class SegmentTabs extends StatelessWidget {
//   const SegmentTabs({
//     super.key,
//     required this.labels,
//     required this.selected,
//     required this.onChanged,
//   });
//   final List<String> labels;
//   final int selected;
//   final ValueChanged<int> onChanged;

//   @override
//   Widget build(BuildContext context) => Container(
//     padding: const EdgeInsets.all(5),
//     decoration: BoxDecoration(
//       color: AppColors.surface,
//       borderRadius: BorderRadius.circular(18),
//       border: Border.all(color: AppColors.border),
//       boxShadow: const [
//         BoxShadow(
//           color: AppColors.cardShadow,
//           blurRadius: 16,
//           offset: Offset(0, 6),
//         ),
//       ],
//     ),
//     child: Row(
//       children: List.generate(labels.length, (i) {
//         final on = i == selected;
//         return Expanded(
//           child: GestureDetector(
//             onTap: () => onChanged(i),
//             behavior: HitTestBehavior.opaque,
//             child: AnimatedContainer(
//               duration: const Duration(milliseconds: 250),
//               curve: Curves.easeOutCubic,
//               padding: const EdgeInsets.symmetric(vertical: 11),
//               decoration: BoxDecoration(
//                 gradient: on ? AppColors.primaryGradient : null,
//                 borderRadius: BorderRadius.circular(14),
//               ),
//               child: Center(
//                 child: Text(
//                   labels[i],
//                   style: TextStyle(
//                     color: on
//                         ? AppColors.textOnPrimary
//                         : AppColors.textSecondary,
//                     fontSize: 13.5,
//                     fontWeight: FontWeight.w700,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         );
//       }),
//     ),
//   );
// }

// class CategoryChips extends StatelessWidget {
//   const CategoryChips({
//     super.key,
//     required this.selected,
//     required this.onChanged,
//   });
//   final int selected;
//   final ValueChanged<int> onChanged;

//   @override
//   Widget build(BuildContext context) => SizedBox(
//     height: 40,
//     child: ListView.separated(
//       scrollDirection: Axis.horizontal,
//       padding: const EdgeInsets.symmetric(horizontal: 20),
//       itemCount: _categories.length,
//       separatorBuilder: (_, _) => const SizedBox(width: 8),
//       itemBuilder: (_, i) {
//         final on = i == selected;
//         return GestureDetector(
//           onTap: () => onChanged(i),
//           child: AnimatedContainer(
//             duration: const Duration(milliseconds: 200),
//             padding: const EdgeInsets.symmetric(horizontal: 16),
//             alignment: Alignment.center,
//             decoration: BoxDecoration(
//               color: on ? AppColors.accent : AppColors.surface,
//               borderRadius: BorderRadius.circular(20),
//               border: Border.all(
//                 color: on ? AppColors.accent : AppColors.border,
//               ),
//             ),
//             child: Text(
//               _categories[i],
//               style: TextStyle(
//                 color: on ? AppColors.textOnPrimary : AppColors.textSecondary,
//                 fontSize: 13,
//                 fontWeight: FontWeight.w700,
//               ),
//             ),
//           ),
//         );
//       },
//     ),
//   );
// }

// class ItemCard extends StatelessWidget {
//   const ItemCard({super.key, required this.item});
//   final LostFoundItem item;

//   @override
//   Widget build(BuildContext context) => Material(
//     color: AppColors.surface,
//     borderRadius: BorderRadius.circular(22),
//     elevation: 0,
//     child: InkWell(
//       borderRadius: BorderRadius.circular(22),
//       onTap: () => Navigator.push(
//         context,
//         MaterialPageRoute(builder: (_) => LostFoundDetailScreen(item: item)),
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
//         child: Row(
//           children: [
//             ItemPhotoTile(icon: item.icon, size: 84),
//             const SizedBox(width: 14),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       Expanded(
//                         child: Text(
//                           item.title,
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis,
//                           style: const TextStyle(
//                             color: AppColors.textPrimary,
//                             fontSize: 15.5,
//                             fontWeight: FontWeight.w800,
//                           ),
//                         ),
//                       ),
//                       const SizedBox(width: 6),
//                       TypeChip(item.type),
//                     ],
//                   ),
//                   const SizedBox(height: 8),
//                   _MetaRow(Icons.place_rounded, item.location, AppColors.pink),
//                   const SizedBox(height: 4),
//                   _MetaRow(
//                     Icons.access_time_rounded,
//                     item.time,
//                     AppColors.textHint,
//                   ),
//                   const SizedBox(height: 4),
//                   _MetaRow(Icons.person_rounded, item.name, AppColors.accent),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     ),
//   );
// }

// class ItemPhotoTile extends StatelessWidget {
//   const ItemPhotoTile({super.key, required this.icon, required this.size});
//   final IconData icon;
//   final double size;

//   @override
//   Widget build(BuildContext context) => Container(
//     width: size,
//     height: size,
//     decoration: BoxDecoration(
//       gradient: AppColors.heroGradient,
//       borderRadius: BorderRadius.circular(size * 0.25),
//     ),
//     child: Icon(icon, size: size * 0.45, color: AppColors.accent),
//   );
// }

// class TypeChip extends StatelessWidget {
//   const TypeChip(this.type, {super.key});
//   final ItemType type;

//   @override
//   Widget build(BuildContext context) {
//     final found = type == ItemType.found;
//     final color = found ? AppColors.success : AppColors.error;
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//       decoration: BoxDecoration(
//         color: found ? AppColors.successSoft : AppColors.errorSoft,
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Container(
//             width: 6,
//             height: 6,
//             decoration: BoxDecoration(color: color, shape: BoxShape.circle),
//           ),
//           const SizedBox(width: 5),
//           Text(
//             found ? 'Found' : 'Lost',
//             style: TextStyle(
//               color: color,
//               fontSize: 11.5,
//               fontWeight: FontWeight.w800,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _MetaRow extends StatelessWidget {
//   const _MetaRow(this.icon, this.text, this.color);
//   final IconData icon;
//   final String text;
//   final Color color;

//   @override
//   Widget build(BuildContext context) => Row(
//     children: [
//       Icon(icon, size: 14, color: color),
//       const SizedBox(width: 5),
//       Expanded(
//         child: Text(
//           text,
//           maxLines: 1,
//           overflow: TextOverflow.ellipsis,
//           style: const TextStyle(
//             color: AppColors.textSecondary,
//             fontSize: 12.5,
//           ),
//         ),
//       ),
//     ],
//   );
// }

// class EmptyState extends StatelessWidget {
//   const EmptyState({super.key});

//   @override
//   Widget build(BuildContext context) => const Center(
//     child: Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         _IconTile(
//           Icons.search_off_rounded,
//           AppColors.accent,
//           AppColors.accentSoft,
//           size: 72,
//         ),
//         SizedBox(height: 14),
//         Text(
//           'Nothing here yet',
//           style: TextStyle(
//             color: AppColors.textPrimary,
//             fontSize: 17,
//             fontWeight: FontWeight.w800,
//           ),
//         ),
//         SizedBox(height: 4),
//         Text(
//           'Try another category or report an item.',
//           style: TextStyle(color: AppColors.textHint, fontSize: 13),
//         ),
//       ],
//     ),
//   );
// }

// class ReportFab extends StatelessWidget {
//   const ReportFab({super.key});

//   @override
//   Widget build(BuildContext context) => Container(
//     decoration: BoxDecoration(
//       gradient: AppColors.primaryGradient,
//       borderRadius: BorderRadius.circular(22),
//       boxShadow: const [
//         BoxShadow(
//           color: AppColors.shadowStrong,
//           blurRadius: 22,
//           offset: Offset(0, 10),
//         ),
//       ],
//     ),
//     child: Material(
//       color: Colors.transparent,
//       child: InkWell(
//         borderRadius: BorderRadius.circular(22),
//         onTap: () => Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => const ReportItemScreen()),
//         ),
//         child: const Padding(
//           padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
//           child: Row(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Icon(
//                 Icons.add_a_photo_rounded,
//                 color: AppColors.textOnPrimary,
//                 size: 20,
//               ),
//               SizedBox(width: 10),
//               Text(
//                 'Report item',
//                 style: TextStyle(
//                   color: AppColors.textOnPrimary,
//                   fontSize: 14.5,
//                   fontWeight: FontWeight.w800,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     ),
//   );
// }

// /* ───────────────────────── DETAIL SCREEN ───────────────────────── */

// class LostFoundDetailScreen extends StatelessWidget {
//   const LostFoundDetailScreen({super.key, required this.item});
//   final LostFoundItem item;

//   @override
//   Widget build(BuildContext context) {
//     final found = item.type == ItemType.found;
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       bottomNavigationBar: DetailActionBar(item: item),
//       body: DecoratedBox(
//         decoration: const BoxDecoration(gradient: AppColors.pageGradient),
//         child: ListView(
//           padding: const EdgeInsets.only(bottom: 20),
//           children: [
//             DetailHeader(item: item),
//             Padding(
//               padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
//               child: Column(
//                 children: [
//                   _Card(
//                     child: Column(
//                       children: [
//                         DetailRow(
//                           Icons.place_rounded,
//                           found ? 'Found at' : 'Lost at',
//                           item.location,
//                           AppColors.pink,
//                           AppColors.pinkSoft,
//                         ),
//                         const _Line(),
//                         DetailRow(
//                           Icons.access_time_rounded,
//                           'Date & time',
//                           item.time,
//                           AppColors.accent,
//                           AppColors.accentSoft,
//                         ),
//                         const _Line(),
//                         DetailRow(
//                           Icons.inventory_2_rounded,
//                           found ? 'Currently kept at' : 'Last seen',
//                           item.keptAt,
//                           AppColors.warning,
//                           AppColors.warningSoft,
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: 14),
//                   FinderCard(item: item),
//                   const SizedBox(height: 14),
//                   _Card(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         const Text(
//                           'Description',
//                           style: TextStyle(
//                             color: AppColors.textPrimary,
//                             fontSize: 15.5,
//                             fontWeight: FontWeight.w800,
//                           ),
//                         ),
//                         const SizedBox(height: 8),
//                         Text(
//                           item.description,
//                           style: const TextStyle(
//                             color: AppColors.textSecondary,
//                             fontSize: 13.5,
//                             height: 1.5,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: 14),
//                   const SafetyNote(),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class DetailHeader extends StatelessWidget {
//   const DetailHeader({super.key, required this.item});
//   final LostFoundItem item;

//   @override
//   Widget build(BuildContext context) => Container(
//     width: double.infinity,
//     padding: const EdgeInsets.only(bottom: 28),
//     decoration: const BoxDecoration(
//       gradient: AppColors.cardGradient,
//       borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
//       boxShadow: [
//         BoxShadow(
//           color: AppColors.shadowStrong,
//           blurRadius: 28,
//           offset: Offset(0, 14),
//         ),
//       ],
//     ),
//     child: SafeArea(
//       bottom: false,
//       child: Padding(
//         padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
//         child: Column(
//           children: [
//             Row(
//               children: [
//                 GestureDetector(
//                   onTap: () => Navigator.maybePop(context),
//                   child: Container(
//                     width: 42,
//                     height: 42,
//                     decoration: BoxDecoration(
//                       color: AppColors.onPrimaryFaint,
//                       borderRadius: BorderRadius.circular(14),
//                     ),
//                     child: const Icon(
//                       Icons.arrow_back_ios_new_rounded,
//                       size: 18,
//                       color: AppColors.textOnPrimary,
//                     ),
//                   ),
//                 ),
//                 const Spacer(),
//                 Container(
//                   width: 42,
//                   height: 42,
//                   decoration: BoxDecoration(
//                     color: AppColors.onPrimaryFaint,
//                     borderRadius: BorderRadius.circular(14),
//                   ),
//                   child: const Icon(
//                     Icons.share_rounded,
//                     size: 18,
//                     color: AppColors.textOnPrimary,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 14),
//             Container(
//               width: 110,
//               height: 110,
//               decoration: BoxDecoration(
//                 color: AppColors.surface,
//                 borderRadius: BorderRadius.circular(34),
//                 boxShadow: const [
//                   BoxShadow(
//                     color: AppColors.shadowStrong,
//                     blurRadius: 24,
//                     offset: Offset(0, 10),
//                   ),
//                 ],
//               ),
//               child: Icon(item.icon, size: 52, color: AppColors.accent),
//             ),
//             const SizedBox(height: 16),
//             Text(
//               item.title,
//               textAlign: TextAlign.center,
//               style: const TextStyle(
//                 color: AppColors.textOnPrimary,
//                 fontSize: 22,
//                 fontWeight: FontWeight.w800,
//               ),
//             ),
//             const SizedBox(height: 10),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 TypeChip(item.type),
//                 const SizedBox(width: 8),
//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 12,
//                     vertical: 4,
//                   ),
//                   decoration: BoxDecoration(
//                     color: AppColors.onPrimaryFaint,
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   child: Text(
//                     item.category,
//                     style: const TextStyle(
//                       color: AppColors.textOnPrimary,
//                       fontSize: 11.5,
//                       fontWeight: FontWeight.w700,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     ),
//   );
// }

// class DetailRow extends StatelessWidget {
//   const DetailRow(
//     this.icon,
//     this.label,
//     this.value,
//     this.color,
//     this.bg, {
//     super.key,
//   });
//   final IconData icon;
//   final String label, value;
//   final Color color, bg;

//   @override
//   Widget build(BuildContext context) => Padding(
//     padding: const EdgeInsets.symmetric(vertical: 10),
//     child: Row(
//       children: [
//         _IconTile(icon, color, bg, size: 42),
//         const SizedBox(width: 12),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 label,
//                 style: const TextStyle(color: AppColors.textHint, fontSize: 12),
//               ),
//               const SizedBox(height: 2),
//               Text(
//                 value,
//                 style: const TextStyle(
//                   color: AppColors.textPrimary,
//                   fontSize: 14.5,
//                   fontWeight: FontWeight.w700,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     ),
//   );
// }

// class FinderCard extends StatelessWidget {
//   const FinderCard({super.key, required this.item});
//   final LostFoundItem item;

//   @override
//   Widget build(BuildContext context) => _Card(
//     child: Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           item.type == ItemType.found ? 'Finder details' : 'Owner details',
//           style: const TextStyle(
//             color: AppColors.textPrimary,
//             fontSize: 15.5,
//             fontWeight: FontWeight.w800,
//           ),
//         ),
//         const SizedBox(height: 14),
//         Row(
//           children: [
//             Container(
//               padding: const EdgeInsets.all(2.5),
//               decoration: const BoxDecoration(
//                 shape: BoxShape.circle,
//                 gradient: AppColors.accentGradient,
//               ),
//               child: CircleAvatar(
//                 radius: 24,
//                 backgroundColor: AppColors.surface,
//                 child: Text(
//                   item.name[0],
//                   style: const TextStyle(
//                     color: AppColors.primary,
//                     fontSize: 18,
//                     fontWeight: FontWeight.w800,
//                   ),
//                 ),
//               ),
//             ),
//             const SizedBox(width: 12),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     item.name,
//                     style: const TextStyle(
//                       color: AppColors.textPrimary,
//                       fontSize: 15.5,
//                       fontWeight: FontWeight.w800,
//                     ),
//                   ),
//                   const SizedBox(height: 2),
//                   Text(
//                     item.dept,
//                     style: const TextStyle(
//                       color: AppColors.textHint,
//                       fontSize: 12.5,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const _IconTile(
//               Icons.verified_rounded,
//               AppColors.success,
//               AppColors.successSoft,
//               size: 38,
//             ),
//           ],
//         ),
//         const SizedBox(height: 14),
//         Container(
//           padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
//           decoration: BoxDecoration(
//             color: AppColors.backgroundSoft,
//             borderRadius: BorderRadius.circular(16),
//           ),
//           child: Row(
//             children: [
//               const Icon(
//                 Icons.phone_rounded,
//                 size: 18,
//                 color: AppColors.accent,
//               ),
//               const SizedBox(width: 10),
//               Text(
//                 item.phone,
//                 style: const TextStyle(
//                   color: AppColors.textPrimary,
//                   fontSize: 14.5,
//                   fontWeight: FontWeight.w700,
//                 ),
//               ),
//               const Spacer(),
//               const Icon(
//                 Icons.copy_rounded,
//                 size: 18,
//                 color: AppColors.textHint,
//               ),
//             ],
//           ),
//         ),
//       ],
//     ),
//   );
// }

// class SafetyNote extends StatelessWidget {
//   const SafetyNote({super.key});

//   @override
//   Widget build(BuildContext context) => Container(
//     padding: const EdgeInsets.all(14),
//     decoration: BoxDecoration(
//       color: AppColors.warningSoft,
//       borderRadius: BorderRadius.circular(18),
//     ),
//     child: const Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Icon(Icons.shield_rounded, size: 20, color: AppColors.warning),
//         SizedBox(width: 10),
//         Expanded(
//           child: Text(
//             'Meet in a public campus area or at the security desk. Be ready to prove ownership before collecting.',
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

// class DetailActionBar extends StatelessWidget {
//   const DetailActionBar({super.key, required this.item});
//   final LostFoundItem item;

//   @override
//   Widget build(BuildContext context) => Container(
//     decoration: const BoxDecoration(
//       color: AppColors.surface,
//       boxShadow: [
//         BoxShadow(
//           color: AppColors.cardShadow,
//           blurRadius: 20,
//           offset: Offset(0, -6),
//         ),
//       ],
//     ),
//     child: SafeArea(
//       child: Padding(
//         padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
//         child: Row(
//           children: [
//             Expanded(
//               child: SizedBox(
//                 height: 54,
//                 child: OutlinedButton.icon(
//                   onPressed: () {}, // TODO: url_launcher -> tel:phone
//                   icon: const Icon(Icons.call_rounded, size: 18),
//                   label: const Text('Call'),
//                   style: OutlinedButton.styleFrom(
//                     foregroundColor: AppColors.accent,
//                     side: const BorderSide(color: AppColors.border, width: 1.5),
//                     textStyle: const TextStyle(
//                       fontWeight: FontWeight.w800,
//                       fontSize: 14.5,
//                     ),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(18),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//             const SizedBox(width: 12),
//             Expanded(
//               flex: 2,
//               child: GradientButton(
//                 label: item.type == ItemType.found
//                     ? 'This is mine'
//                     : 'I found this',
//                 icon: Icons.back_hand_rounded,
//                 onTap: () {},
//               ),
//             ),
//           ],
//         ),
//       ),
//     ),
//   );
// }

// /* ───────────────────────── REPORT SCREEN ───────────────────────── */

// class ReportItemScreen extends StatefulWidget {
//   const ReportItemScreen({super.key});

//   @override
//   State<ReportItemScreen> createState() => _ReportItemScreenState();
// }

// class _ReportItemScreenState extends State<ReportItemScreen> {
//   bool _found = true;
//   int _cat = 1;

//   @override
//   Widget build(BuildContext context) => Scaffold(
//     backgroundColor: AppColors.background,
//     body: DecoratedBox(
//       decoration: const BoxDecoration(gradient: AppColors.pageGradient),
//       child: SafeArea(
//         child: ListView(
//           padding: const EdgeInsets.fromLTRB(20, 12, 20, 30),
//           children: [
//             Row(
//               children: [
//                 _RoundButton(
//                   Icons.arrow_back_ios_new_rounded,
//                   () => Navigator.maybePop(context),
//                 ),
//                 const SizedBox(width: 14),
//                 const Text(
//                   'Report an item',
//                   style: TextStyle(
//                     color: AppColors.textPrimary,
//                     fontSize: 22,
//                     fontWeight: FontWeight.w800,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 20),
//             SegmentTabs(
//               labels: const ['I found something', 'I lost something'],
//               selected: _found ? 0 : 1,
//               onChanged: (i) => setState(() => _found = i == 0),
//             ),
//             const SizedBox(height: 18),
//             const PhotoPicker(),
//             const SizedBox(height: 18),
//             const FormLabel('Item name'),
//             const FormField2(
//               hint: 'e.g. Blue iPhone 13',
//               icon: Icons.title_rounded,
//             ),
//             const SizedBox(height: 16),
//             const FormLabel('Category'),
//             SizedBox(
//               height: 40,
//               child: ListView.separated(
//                 scrollDirection: Axis.horizontal,
//                 itemCount: _categories.length - 1,
//                 separatorBuilder: (_, __) => const SizedBox(width: 8),
//                 itemBuilder: (_, i) {
//                   final on = _cat == i + 1;
//                   return GestureDetector(
//                     onTap: () => setState(() => _cat = i + 1),
//                     child: AnimatedContainer(
//                       duration: const Duration(milliseconds: 200),
//                       padding: const EdgeInsets.symmetric(horizontal: 16),
//                       alignment: Alignment.center,
//                       decoration: BoxDecoration(
//                         color: on ? AppColors.accent : AppColors.surface,
//                         borderRadius: BorderRadius.circular(20),
//                         border: Border.all(
//                           color: on ? AppColors.accent : AppColors.border,
//                         ),
//                       ),
//                       child: Text(
//                         _categories[i + 1],
//                         style: TextStyle(
//                           color: on
//                               ? AppColors.textOnPrimary
//                               : AppColors.textSecondary,
//                           fontSize: 13,
//                           fontWeight: FontWeight.w700,
//                         ),
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//             const SizedBox(height: 16),
//             FormLabel(
//               _found ? 'Where did you find it?' : 'Where did you lose it?',
//             ),
//             const FormField2(
//               hint: 'e.g. Library, 2nd floor',
//               icon: Icons.place_rounded,
//             ),
//             const SizedBox(height: 16),
//             const FormLabel('Date & time'),
//             const FormField2(
//               hint: 'Today, 10:30 AM',
//               icon: Icons.access_time_rounded,
//             ),
//             if (_found) ...[
//               const SizedBox(height: 16),
//               const FormLabel('Currently kept at'),
//               const FormField2(
//                 hint: 'With me / Security desk',
//                 icon: Icons.inventory_2_rounded,
//               ),
//             ],
//             const SizedBox(height: 16),
//             const FormLabel('Description'),
//             const FormField2(
//               hint: 'Colour, brand, marks or anything that helps identify it',
//               icon: Icons.notes_rounded,
//               lines: 4,
//             ),
//             const SizedBox(height: 16),
//             const FormLabel('Contact phone'),
//             const FormField2(
//               hint: '+91 00000 00000',
//               icon: Icons.phone_rounded,
//               type: TextInputType.phone,
//             ),
//             const SizedBox(height: 24),
//             GradientButton(
//               label: _found ? 'Post found item' : 'Post lost item',
//               icon: Icons.send_rounded,
//               onTap: () {
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(
//                     content: Text('Posted! Students can now see it.'),
//                   ),
//                 );
//                 Navigator.pop(context);
//               },
//             ),
//           ],
//         ),
//       ),
//     ),
//   );
// }

// class PhotoPicker extends StatelessWidget {
//   const PhotoPicker({super.key});

//   @override
//   Widget build(BuildContext context) => Container(
//     height: 150,
//     decoration: BoxDecoration(
//       color: AppColors.surface,
//       borderRadius: BorderRadius.circular(24),
//       border: Border.all(color: AppColors.border, width: 1.5),
//       boxShadow: const [
//         BoxShadow(
//           color: AppColors.cardShadow,
//           blurRadius: 16,
//           offset: Offset(0, 6),
//         ),
//       ],
//     ),
//     child: const Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         _IconTile(
//           Icons.add_a_photo_rounded,
//           AppColors.accent,
//           AppColors.accentSoft,
//           size: 56,
//         ),
//         SizedBox(height: 10),
//         Text(
//           'Add photo',
//           style: TextStyle(
//             color: AppColors.textPrimary,
//             fontSize: 14.5,
//             fontWeight: FontWeight.w800,
//           ),
//         ),
//         SizedBox(height: 2),
//         Text(
//           'A clear photo helps the owner find it faster',
//           style: TextStyle(color: AppColors.textHint, fontSize: 12),
//         ),
//       ],
//     ),
//   );
// }

// class FormLabel extends StatelessWidget {
//   const FormLabel(this.text, {super.key});
//   final String text;

//   @override
//   Widget build(BuildContext context) => Padding(
//     padding: const EdgeInsets.only(bottom: 8, left: 2),
//     child: Text(
//       text,
//       style: const TextStyle(
//         color: AppColors.textSecondary,
//         fontSize: 13,
//         fontWeight: FontWeight.w700,
//       ),
//     ),
//   );
// }

// class FormField2 extends StatelessWidget {
//   const FormField2({
//     super.key,
//     required this.hint,
//     required this.icon,
//     this.lines = 1,
//     this.type,
//   });
//   final String hint;
//   final IconData icon;
//   final int lines;
//   final TextInputType? type;

//   @override
//   Widget build(BuildContext context) => TextField(
//     maxLines: lines,
//     keyboardType: type,
//     style: const TextStyle(
//       color: AppColors.textPrimary,
//       fontSize: 14.5,
//       fontWeight: FontWeight.w600,
//     ),
//     decoration: InputDecoration(
//       hintText: hint,
//       hintStyle: const TextStyle(color: AppColors.textHint, fontSize: 14),
//       prefixIcon: Padding(
//         padding: EdgeInsets.only(bottom: (lines - 1) * 22.0),
//         child: Icon(icon, color: AppColors.textHint, size: 20),
//       ),
//       filled: true,
//       fillColor: AppColors.surface,
//       contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
//       enabledBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(18),
//         borderSide: const BorderSide(color: AppColors.border),
//       ),
//       focusedBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(18),
//         borderSide: const BorderSide(color: AppColors.accent, width: 1.6),
//       ),
//     ),
//   );
// }

// /* ───────────────────────── SHARED ───────────────────────── */

// class GradientButton extends StatelessWidget {
//   const GradientButton({
//     super.key,
//     required this.label,
//     required this.icon,
//     required this.onTap,
//   });
//   final String label;
//   final IconData icon;
//   final VoidCallback onTap;

//   @override
//   Widget build(BuildContext context) => Container(
//     height: 54,
//     decoration: BoxDecoration(
//       gradient: AppColors.primaryGradient,
//       borderRadius: BorderRadius.circular(18),
//       boxShadow: const [
//         BoxShadow(
//           color: AppColors.shadowSoft,
//           blurRadius: 18,
//           offset: Offset(0, 8),
//         ),
//       ],
//     ),
//     child: Material(
//       color: Colors.transparent,
//       child: InkWell(
//         borderRadius: BorderRadius.circular(18),
//         onTap: onTap,
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(icon, color: AppColors.textOnPrimary, size: 19),
//             const SizedBox(width: 8),
//             Text(
//               label,
//               style: const TextStyle(
//                 color: AppColors.textOnPrimary,
//                 fontSize: 15,
//                 fontWeight: FontWeight.w800,
//               ),
//             ),
//           ],
//         ),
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

// class _Card extends StatelessWidget {
//   const _Card({required this.child});
//   final Widget child;

//   @override
//   Widget build(BuildContext context) => Container(
//     width: double.infinity,
//     padding: const EdgeInsets.all(16),
//     decoration: BoxDecoration(
//       color: AppColors.surface,
//       borderRadius: BorderRadius.circular(22),
//       border: Border.all(color: AppColors.divider),
//       boxShadow: const [
//         BoxShadow(
//           color: AppColors.cardShadow,
//           blurRadius: 18,
//           offset: Offset(0, 8),
//         ),
//       ],
//     ),
//     child: child,
//   );
// }

// class _Line extends StatelessWidget {
//   const _Line();

//   @override
//   Widget build(BuildContext context) =>
//       const Divider(height: 1, color: AppColors.divider);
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

/* ───────────────────────── MODELS + SAMPLE DATA ───────────────────────── */

class LfPerson {
  const LfPerson({
    required this.name,
    required this.dept,
    required this.phone,
    required this.email,
  });
  final String name, dept, phone, email;
}

class LfMatch {
  const LfMatch({
    required this.item,
    required this.icon,
    required this.category,
    required this.percent,
    required this.lostAt,
    required this.foundAt,
    required this.lostTime,
    required this.foundTime,
    required this.keptAt,
    required this.owner,
    required this.finder,
    required this.step,
    required this.reasons,
  });
  final String item, category, lostAt, foundAt, lostTime, foundTime, keptAt;
  final IconData icon;
  final int percent, step;
  final LfPerson owner, finder;
  final List<String> reasons;
}

const _karan = LfPerson(
  name: 'Karan Mehta',
  dept: 'B.Tech CSE • Sem 5',
  phone: '+91 98765 22222',
  email: 'karan.m@college.edu',
);
const _riya = LfPerson(
  name: 'Riya Patel',
  dept: 'B.Tech IT • Sem 3',
  phone: '+91 98765 11111',
  email: 'riya.p@college.edu',
);
const _aman = LfPerson(
  name: 'Aman Verma',
  dept: 'B.Tech ME • Sem 3',
  phone: '+91 98765 44444',
  email: 'aman.v@college.edu',
);
const _sneha = LfPerson(
  name: 'Sneha Joshi',
  dept: 'B.Tech ECE • Sem 5',
  phone: '+91 98765 33333',
  email: 'sneha.j@college.edu',
);

const _matches = <LfMatch>[
  LfMatch(
    item: 'Student ID Card',
    icon: Icons.badge_rounded,
    category: 'ID Cards',
    percent: 94,
    lostAt: 'Canteen',
    foundAt: 'Canteen entrance',
    lostTime: 'Yesterday, 1:15 PM',
    foundTime: 'Yesterday, 1:40 PM',
    keptAt: 'With the finder',
    owner: _karan,
    finder: _riya,
    step: 1,
    reasons: [
      'Same category',
      'Same location',
      'Time within 30 min',
      'Name matches',
    ],
  ),
  LfMatch(
    item: 'Hostel Room Keys',
    icon: Icons.vpn_key_rounded,
    category: 'Keys',
    percent: 81,
    lostAt: 'Sports ground',
    foundAt: 'Near football goal',
    lostTime: '2 days ago',
    foundTime: '2 days ago',
    keptAt: 'Security desk',
    owner: _aman,
    finder: _sneha,
    step: 0,
    reasons: ['Same category', 'Nearby location', 'Red keychain matches'],
  ),
];

const _steps = ['Matched', 'Contacted', 'Verified', 'Handed over'];

/* ───────────────────────── HUB SCREEN ───────────────────────── */

class LostFoundHubScreen extends StatelessWidget {
  const LostFoundHubScreen({super.key});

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
          top: 420,
          left: -90,
          child: _Orb(220, AppColors.orbCyan),
        ),
        SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
            children: [
              Row(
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
                          'Lost & Found',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          'We match lost and found items for you',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 12.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _RoundButton(Icons.history_rounded, () {}),
                ],
              ),
              const SizedBox(height: 22),
              const Row(
                children: [
                  Expanded(
                    child: ReportChoiceCard(
                      isFound: false,
                      title: 'I lost\nsomething',
                      subtitle: 'Report your lost item',
                      icon: Icons.search_rounded,
                      colors: [AppColors.error, AppColors.pink],
                    ),
                  ),
                  SizedBox(width: 14),
                  Expanded(
                    child: ReportChoiceCard(
                      isFound: true,
                      title: 'I found\nsomething',
                      subtitle: 'Help return it to the owner',
                      icon: Icons.volunteer_activism_rounded,
                      colors: [AppColors.success, AppColors.highlight],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              const HowItWorksStrip(),
              const SizedBox(height: 26),
              const Row(
                children: [
                  Text(
                    'Smart matches',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(width: 8),
                  _CountBadge('2'),
                ],
              ),
              const SizedBox(height: 14),
              for (final m in _matches) ...[
                MatchCard(match: m),
                const SizedBox(height: 12),
              ],
            ],
          ),
        ),
      ],
    ),
  );
}

class ReportChoiceCard extends StatelessWidget {
  const ReportChoiceCard({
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
      height: 190,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
        borderRadius: BorderRadius.circular(26),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadowSoft,
            blurRadius: 22,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -34,
            top: -34,
            child: Container(
              width: 100,
              height: 100,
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
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(icon, color: colors.first, size: 24),
              ),
              const Spacer(),
              Text(
                title,
                style: const TextStyle(
                  color: AppColors.textOnPrimary,
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  height: 1.15,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                subtitle,
                style: const TextStyle(
                  color: AppColors.onPrimaryMuted,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

class HowItWorksStrip extends StatelessWidget {
  const HowItWorksStrip({super.key});

  @override
  Widget build(BuildContext context) => const _Card(
    child: Row(
      children: [
        _HowStep(
          Icons.edit_note_rounded,
          'Report',
          AppColors.accent,
          AppColors.accentSoft,
        ),
        _HowArrow(),
        _HowStep(
          Icons.auto_awesome_rounded,
          'Auto match',
          AppColors.secondary,
          AppColors.secondarySoft,
        ),
        _HowArrow(),
        _HowStep(
          Icons.forum_rounded,
          'Connect',
          AppColors.success,
          AppColors.successSoft,
        ),
      ],
    ),
  );
}

class _HowStep extends StatelessWidget {
  const _HowStep(this.icon, this.label, this.color, this.bg);
  final IconData icon;
  final String label;
  final Color color, bg;

  @override
  Widget build(BuildContext context) => Expanded(
    child: Column(
      children: [
        _IconTile(icon, color, bg, size: 44),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );
}

class _HowArrow extends StatelessWidget {
  const _HowArrow();

  @override
  Widget build(BuildContext context) =>
      const Icon(Icons.chevron_right_rounded, color: AppColors.textHint);
}

class _CountBadge extends StatelessWidget {
  const _CountBadge(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
    decoration: BoxDecoration(
      gradient: AppColors.accentGradient,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      text,
      style: const TextStyle(
        color: AppColors.textOnPrimary,
        fontSize: 12,
        fontWeight: FontWeight.w800,
      ),
    ),
  );
}

class MatchCard extends StatelessWidget {
  const MatchCard({super.key, required this.match});
  final LfMatch match;

  @override
  Widget build(BuildContext context) => Material(
    color: AppColors.surface,
    borderRadius: BorderRadius.circular(24),
    child: InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => MatchDetailScreen(match: match)),
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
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
          children: [
            Row(
              children: [
                _IconTile(
                  match.icon,
                  AppColors.accent,
                  AppColors.accentSoft,
                  size: 52,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        match.item,
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        match.category,
                        style: const TextStyle(
                          color: AppColors.textHint,
                          fontSize: 12.5,
                        ),
                      ),
                    ],
                  ),
                ),
                MatchPercent(match.percent),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: _PersonMini(
                    'Lost by',
                    match.owner.name,
                    AppColors.error,
                    AppColors.errorSoft,
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Icon(
                    Icons.sync_alt_rounded,
                    size: 20,
                    color: AppColors.accent,
                  ),
                ),
                Expanded(
                  child: _PersonMini(
                    'Found by',
                    match.finder.name,
                    AppColors.success,
                    AppColors.successSoft,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(child: ProgressBar(step: match.step)),
                const SizedBox(width: 12),
                Text(
                  _steps[match.step],
                  style: const TextStyle(
                    color: AppColors.accent,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

class MatchPercent extends StatelessWidget {
  const MatchPercent(this.percent, {super.key});
  final int percent;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    decoration: BoxDecoration(
      color: AppColors.successSoft,
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
      children: [
        Text(
          '$percent%',
          style: const TextStyle(
            color: AppColors.success,
            fontSize: 17,
            fontWeight: FontWeight.w800,
          ),
        ),
        const Text(
          'match',
          style: TextStyle(color: AppColors.success, fontSize: 10.5),
        ),
      ],
    ),
  );
}

class _PersonMini extends StatelessWidget {
  const _PersonMini(this.label, this.name, this.color, this.bg);
  final String label, name;
  final Color color, bg;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 13.5,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    ),
  );
}

class ProgressBar extends StatelessWidget {
  const ProgressBar({super.key, required this.step});
  final int step;

  @override
  Widget build(BuildContext context) => Row(
    children: List.generate(
      4,
      (i) => Expanded(
        child: Container(
          height: 6,
          margin: EdgeInsets.only(right: i == 3 ? 0 : 4),
          decoration: BoxDecoration(
            gradient: i <= step ? AppColors.primaryGradient : null,
            color: i <= step ? null : AppColors.divider,
            borderRadius: BorderRadius.circular(6),
          ),
        ),
      ),
    ),
  );
}

/* ───────────────────────── REPORT FORM ───────────────────────── */

class ReportFormScreen extends StatefulWidget {
  const ReportFormScreen({super.key, required this.isFound});
  final bool isFound;

  @override
  State<ReportFormScreen> createState() => _ReportFormScreenState();
}

class _ReportFormScreenState extends State<ReportFormScreen> {
  static const _cats = [
    'Phones',
    'ID Cards',
    'Bags',
    'Keys',
    'Books',
    'Wallets',
    'Other',
  ];
  int _cat = 0;

  @override
  Widget build(BuildContext context) {
    final found = widget.isFound;
    final color = found ? AppColors.success : AppColors.error;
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
                  Expanded(
                    child: Text(
                      found ? 'Report found item' : 'Report lost item',
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: found ? AppColors.successSoft : AppColors.errorSoft,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    Icon(Icons.auto_awesome_rounded, color: color, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        found
                            ? 'We will instantly check this against all lost reports and connect you with the owner.'
                            : 'We will check this against all found items and alert you the moment there is a match.',
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12.5,
                          height: 1.45,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              const _PhotoBox(),
              const SizedBox(height: 18),
              const _Label('Item name'),
              const _Field(
                hint: 'e.g. Student ID card',
                icon: Icons.title_rounded,
              ),
              const SizedBox(height: 16),
              const _Label('Category'),
              SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _cats.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (_, i) {
                    final on = _cat == i;
                    return GestureDetector(
                      onTap: () => setState(() => _cat = i),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: on ? AppColors.accent : AppColors.surface,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: on ? AppColors.accent : AppColors.border,
                          ),
                        ),
                        child: Text(
                          _cats[i],
                          style: TextStyle(
                            color: on
                                ? AppColors.textOnPrimary
                                : AppColors.textSecondary,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              _Label(
                found ? 'Where did you find it?' : 'Where did you lose it?',
              ),
              const _Field(
                hint: 'e.g. Canteen, Library 2nd floor',
                icon: Icons.place_rounded,
              ),
              const SizedBox(height: 16),
              _Label(found ? 'When did you find it?' : 'When did you lose it?'),
              const _Field(
                hint: 'Today, 10:30 AM',
                icon: Icons.access_time_rounded,
              ),
              if (found) ...[
                const SizedBox(height: 16),
                const _Label('Currently kept at'),
                const _Field(
                  hint: 'With me / Security desk',
                  icon: Icons.inventory_2_rounded,
                ),
              ],
              const SizedBox(height: 16),
              _Label(
                found
                    ? 'Description (do not reveal everything)'
                    : 'Identification marks',
              ),
              _Field(
                hint: found
                    ? 'Colour, brand, condition'
                    : 'Scratches, stickers, wallpaper, name written…',
                icon: Icons.notes_rounded,
                lines: 4,
              ),
              const SizedBox(height: 16),
              const _Card(
                child: Row(
                  children: [
                    _IconTile(
                      Icons.lock_person_rounded,
                      AppColors.secondary,
                      AppColors.secondarySoft,
                      size: 42,
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Your name, department and phone are shared only with the matched person.',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12.5,
                          height: 1.45,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              _GradBtn(
                label: found ? 'Submit & find owner' : 'Submit & find my item',
                icon: Icons.auto_awesome_rounded,
                onTap: () async {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (_) => const ScanningDialog(),
                  );
                  await Future.delayed(const Duration(milliseconds: 1600));
                  if (!mounted) return;
                  Navigator.pop(context);
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MatchDetailScreen(match: _matches[0]),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ScanningDialog extends StatelessWidget {
  const ScanningDialog({super.key});

  @override
  Widget build(BuildContext context) => Dialog(
    backgroundColor: AppColors.surface,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
    child: const Padding(
      padding: EdgeInsets.all(28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 54,
            height: 54,
            child: CircularProgressIndicator(
              strokeWidth: 5,
              color: AppColors.accent,
            ),
          ),
          SizedBox(height: 20),
          Text(
            'Finding matches…',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 17,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 4),
          Text(
            'Comparing category, place and time',
            style: TextStyle(color: AppColors.textHint, fontSize: 12.5),
          ),
        ],
      ),
    ),
  );
}

/* ───────────────────────── MATCH DETAIL ───────────────────────── */

class MatchDetailScreen extends StatelessWidget {
  const MatchDetailScreen({super.key, required this.match});
  final LfMatch match;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.background,
    bottomNavigationBar: MatchActionBar(match: match),
    body: DecoratedBox(
      decoration: const BoxDecoration(gradient: AppColors.pageGradient),
      child: ListView(
        padding: const EdgeInsets.only(bottom: 20),
        children: [
          MatchHeader(match: match),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Card(child: ProgressTracker(step: match.step)),
                const SizedBox(height: 14),
                MatchReasons(reasons: match.reasons),
                const SizedBox(height: 22),
                const _SectionTitle('People in this match'),
                PersonCard(
                  person: match.owner,
                  isOwner: true,
                  isMe: true,
                  match: match,
                ),
                const SizedBox(height: 12),
                PersonCard(
                  person: match.finder,
                  isOwner: false,
                  isMe: false,
                  match: match,
                ),
                const SizedBox(height: 22),
                const _SectionTitle('Where & when'),
                _Card(
                  child: Column(
                    children: [
                      _InfoLine(
                        Icons.search_rounded,
                        'Lost at',
                        '${match.lostAt} • ${match.lostTime}',
                        AppColors.error,
                        AppColors.errorSoft,
                      ),
                      const Divider(height: 22, color: AppColors.divider),
                      _InfoLine(
                        Icons.volunteer_activism_rounded,
                        'Found at',
                        '${match.foundAt} • ${match.foundTime}',
                        AppColors.success,
                        AppColors.successSoft,
                      ),
                      const Divider(height: 22, color: AppColors.divider),
                      _InfoLine(
                        Icons.inventory_2_rounded,
                        'Currently kept at',
                        match.keptAt,
                        AppColors.warning,
                        AppColors.warningSoft,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                const _Card(
                  color: AppColors.warningSoft,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.shield_rounded,
                        size: 20,
                        color: AppColors.warning,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Meet at a public campus spot or the security desk. The finder will ask you to prove ownership before handing over.',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 12.5,
                            height: 1.45,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class MatchHeader extends StatelessWidget {
  const MatchHeader({super.key, required this.match});
  final LfMatch match;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.only(bottom: 28),
    decoration: const BoxDecoration(
      gradient: AppColors.cardGradient,
      borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
      boxShadow: [
        BoxShadow(
          color: AppColors.shadowStrong,
          blurRadius: 28,
          offset: Offset(0, 14),
        ),
      ],
    ),
    child: SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
        child: Column(
          children: [
            Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.maybePop(context),
                  child: Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: AppColors.onPrimaryFaint,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      size: 18,
                      color: AppColors.textOnPrimary,
                    ),
                  ),
                ),
                const Expanded(
                  child: Text(
                    'Match found 🎉',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.textOnPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 42),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const _HeaderBubble(
                  Icons.search_rounded,
                  'Lost',
                  AppColors.error,
                ),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 12),
                  padding: const EdgeInsets.all(10),
                  decoration: const BoxDecoration(
                    gradient: AppColors.accentGradient,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.link_rounded,
                    color: AppColors.textOnPrimary,
                    size: 22,
                  ),
                ),
                const _HeaderBubble(
                  Icons.volunteer_activism_rounded,
                  'Found',
                  AppColors.success,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              match.item,
              style: const TextStyle(
                color: AppColors.textOnPrimary,
                fontSize: 22,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.onPrimaryFaint,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${match.percent}% match confidence',
                style: const TextStyle(
                  color: AppColors.textOnPrimary,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _HeaderBubble extends StatelessWidget {
  const _HeaderBubble(this.icon, this.label, this.color);
  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Container(
        width: 78,
        height: 78,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(26),
          boxShadow: const [
            BoxShadow(
              color: AppColors.shadowStrong,
              blurRadius: 20,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Icon(icon, color: color, size: 36),
      ),
      const SizedBox(height: 8),
      Text(
        label,
        style: const TextStyle(
          color: AppColors.onPrimaryMuted,
          fontSize: 12.5,
          fontWeight: FontWeight.w700,
        ),
      ),
    ],
  );
}

class ProgressTracker extends StatelessWidget {
  const ProgressTracker({super.key, required this.step});
  final int step;

  @override
  Widget build(BuildContext context) => Row(
    children: List.generate(_steps.length, (i) {
      final done = i <= step;
      return Expanded(
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 3,
                    color: i == 0
                        ? Colors.transparent
                        : (done ? AppColors.accent : AppColors.divider),
                  ),
                ),
                Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    gradient: done ? AppColors.primaryGradient : null,
                    color: done ? null : AppColors.divider,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    done ? Icons.check_rounded : Icons.circle,
                    size: done ? 16 : 8,
                    color: done ? AppColors.textOnPrimary : AppColors.surface,
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 3,
                    color: i == _steps.length - 1
                        ? Colors.transparent
                        : (i < step ? AppColors.accent : AppColors.divider),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              _steps[i],
              style: TextStyle(
                color: done ? AppColors.textPrimary : AppColors.textHint,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      );
    }),
  );
}

class MatchReasons extends StatelessWidget {
  const MatchReasons({super.key, required this.reasons});
  final List<String> reasons;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const _SectionTitle('Why we matched'),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final r in reasons)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.successSoft,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.check_circle_rounded,
                    size: 15,
                    color: AppColors.success,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    r,
                    style: const TextStyle(
                      color: AppColors.success,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    ],
  );
}

class PersonCard extends StatelessWidget {
  const PersonCard({
    super.key,
    required this.person,
    required this.isOwner,
    required this.isMe,
    required this.match,
  });
  final LfPerson person;
  final bool isOwner, isMe;
  final LfMatch match;

  @override
  Widget build(BuildContext context) {
    final color = isOwner ? AppColors.error : AppColors.success;
    final bg = isOwner ? AppColors.errorSoft : AppColors.successSoft;
    return _Card(
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(2.5),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppColors.accentGradient,
                ),
                child: CircleAvatar(
                  radius: 26,
                  backgroundColor: AppColors.surface,
                  child: Text(
                    person.name[0],
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            person.name,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        if (isMe) ...[
                          const SizedBox(width: 6),
                          const Text(
                            '(You)',
                            style: TextStyle(
                              color: AppColors.textHint,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      person.dept,
                      style: const TextStyle(
                        color: AppColors.textHint,
                        fontSize: 12.5,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: bg,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  isOwner ? 'Owner' : 'Finder',
                  style: TextStyle(
                    color: color,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _ContactRow(Icons.phone_rounded, person.phone),
          const SizedBox(height: 8),
          _ContactRow(Icons.mail_rounded, person.email),
          if (!isMe) ...[
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 46,
                    child: OutlinedButton.icon(
                      onPressed: () {}, // TODO: url_launcher -> tel:phone
                      icon: const Icon(Icons.call_rounded, size: 18),
                      label: const Text('Call'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.accent,
                        side: const BorderSide(
                          color: AppColors.border,
                          width: 1.5,
                        ),
                        textStyle: const TextStyle(fontWeight: FontWeight.w800),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: SizedBox(
                    height: 46,
                    child: ElevatedButton.icon(
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => MatchChatScreen(match: match),
                        ),
                      ),
                      icon: const Icon(Icons.chat_bubble_rounded, size: 18),
                      label: const Text('Chat'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.accent,
                        foregroundColor: AppColors.textOnPrimary,
                        elevation: 0,
                        textStyle: const TextStyle(fontWeight: FontWeight.w800),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow(this.icon, this.text);
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
    decoration: BoxDecoration(
      color: AppColors.backgroundSoft,
      borderRadius: BorderRadius.circular(14),
    ),
    child: Row(
      children: [
        Icon(icon, size: 17, color: AppColors.accent),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const Icon(Icons.copy_rounded, size: 16, color: AppColors.textHint),
      ],
    ),
  );
}

class _InfoLine extends StatelessWidget {
  const _InfoLine(this.icon, this.label, this.value, this.color, this.bg);
  final IconData icon;
  final String label, value;
  final Color color, bg;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      _IconTile(icon, color, bg, size: 42),
      const SizedBox(width: 12),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(color: AppColors.textHint, fontSize: 12),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    ],
  );
}

class MatchActionBar extends StatelessWidget {
  const MatchActionBar({super.key, required this.match});
  final LfMatch match;

  @override
  Widget build(BuildContext context) => Container(
    decoration: const BoxDecoration(
      color: AppColors.surface,
      boxShadow: [
        BoxShadow(
          color: AppColors.cardShadow,
          blurRadius: 20,
          offset: Offset(0, -6),
        ),
      ],
    ),
    child: SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
        child: Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 54,
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.error,
                    side: const BorderSide(
                      color: AppColors.errorSoft,
                      width: 1.5,
                    ),
                    textStyle: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  child: const Text('Not mine'),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: _GradBtn(
                label: 'Chat with finder',
                icon: Icons.chat_bubble_rounded,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => MatchChatScreen(match: match),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

/* ───────────────────────── CHAT ───────────────────────── */

class ChatMessage {
  const ChatMessage(this.text, this.mine);
  final String text;
  final bool mine;
}

class MatchChatScreen extends StatefulWidget {
  const MatchChatScreen({super.key, required this.match});
  final LfMatch match;

  @override
  State<MatchChatScreen> createState() => _MatchChatScreenState();
}

class _MatchChatScreenState extends State<MatchChatScreen> {
  final _ctrl = TextEditingController();
  final _messages = <ChatMessage>[
    const ChatMessage('Hi! I think the item you found is mine.', true),
    const ChatMessage(
      'Hello! Can you tell me one detail only the owner would know?',
      false,
    ),
  ];
  static const _quick = [
    'Where can we meet?',
    'I am free after 3 PM',
    'Thank you!',
  ];

  void _send(String text) {
    if (text.trim().isEmpty) return;
    setState(() => _messages.add(ChatMessage(text.trim(), true)));
    _ctrl.clear();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.match.finder;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: DecoratedBox(
        decoration: const BoxDecoration(gradient: AppColors.pageGradient),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 10),
                child: Row(
                  children: [
                    _RoundButton(
                      Icons.arrow_back_ios_new_rounded,
                      () => Navigator.maybePop(context),
                    ),
                    const SizedBox(width: 12),
                    CircleAvatar(
                      radius: 22,
                      backgroundColor: AppColors.accentSoft,
                      child: Text(
                        p.name[0],
                        style: const TextStyle(
                          color: AppColors.accent,
                          fontWeight: FontWeight.w800,
                          fontSize: 17,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            p.name,
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            'Finder • ${widget.match.item}',
                            style: const TextStyle(
                              color: AppColors.textHint,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    _RoundButton(Icons.call_rounded, () {}),
                  ],
                ),
              ),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
                  itemCount: _messages.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (_, i) => ChatBubble(message: _messages[i]),
                ),
              ),
              SizedBox(
                height: 38,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: _quick.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (_, i) => GestureDetector(
                    onTap: () => _send(_quick[i]),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.accentSoft,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        _quick[i],
                        style: const TextStyle(
                          color: AppColors.accent,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 14),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _ctrl,
                        onSubmitted: _send,
                        decoration: InputDecoration(
                          hintText: 'Type a message…',
                          hintStyle: const TextStyle(color: AppColors.textHint),
                          filled: true,
                          fillColor: AppColors.surface,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 14,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(24),
                            borderSide: const BorderSide(
                              color: AppColors.border,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(24),
                            borderSide: const BorderSide(
                              color: AppColors.accent,
                              width: 1.6,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTap: () => _send(_ctrl.text),
                      child: Container(
                        width: 50,
                        height: 50,
                        decoration: const BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.send_rounded,
                          color: AppColors.textOnPrimary,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ChatBubble extends StatelessWidget {
  const ChatBubble({super.key, required this.message});
  final ChatMessage message;

  @override
  Widget build(BuildContext context) => Align(
    alignment: message.mine ? Alignment.centerRight : Alignment.centerLeft,
    child: Container(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.of(context).size.width * 0.75,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        gradient: message.mine ? AppColors.primaryGradient : null,
        color: message.mine ? null : AppColors.surface,
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(20),
          topRight: const Radius.circular(20),
          bottomLeft: Radius.circular(message.mine ? 20 : 4),
          bottomRight: Radius.circular(message.mine ? 4 : 20),
        ),
        border: message.mine ? null : Border.all(color: AppColors.divider),
      ),
      child: Text(
        message.text,
        style: TextStyle(
          color: message.mine ? AppColors.textOnPrimary : AppColors.textPrimary,
          fontSize: 14,
          height: 1.4,
        ),
      ),
    ),
  );
}

/* ───────────────────────── SHARED (private) ───────────────────────── */

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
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
    height: 140,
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
          size: 54,
        ),
        SizedBox(height: 10),
        Text(
          'Add photo',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 14.5,
            fontWeight: FontWeight.w800,
          ),
        ),
        SizedBox(height: 2),
        Text(
          'Clear photos improve match accuracy',
          style: TextStyle(color: AppColors.textHint, fontSize: 12),
        ),
      ],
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

class _Card extends StatelessWidget {
  const _Card({required this.child, this.color = AppColors.surface});
  final Widget child;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: color,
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
    child: child,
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
