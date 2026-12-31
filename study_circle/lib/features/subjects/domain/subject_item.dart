import 'package:flutter/material.dart';

class SubjectItem {
  const SubjectItem({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    required this.circleCount,
  });

  final String id;
  final String name;
  final IconData icon;
  final Color color;
  final int circleCount;
}
