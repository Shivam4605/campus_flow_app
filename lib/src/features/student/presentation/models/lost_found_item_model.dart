import 'package:flutter/material.dart';

import '../screens/loss_found_screen/loss_found_screen.dart';

class LostFoundItem {
  const LostFoundItem({
    required this.title,
    required this.category,
    required this.type,
    required this.icon,
    required this.location,
    required this.time,
    required this.name,
    required this.phone,
    required this.dept,
    required this.description,
    required this.keptAt,
  });
  final String title,
      category,
      location,
      time,
      name,
      phone,
      dept,
      description,
      keptAt;
  final ItemType type;
  final IconData icon;
}
