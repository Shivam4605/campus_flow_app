import 'package:flutter/material.dart';

enum ItemType { lost, found }

class LostFoundItem {
  LostFoundItem({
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
    this.status = 'Open',
  });
  final String title, category, location, time, name, phone, dept, description;
  String keptAt, status;
  final IconData icon;
  final ItemType type;
}
