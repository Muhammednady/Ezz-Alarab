import 'package:flutter/material.dart';

class StatsData {
  final String title;
  final String percentage;
  final bool isPositive;
  final IconData icon;
  final Color iconColor;

  StatsData({
    required this.title,
    required this.percentage,
    required this.isPositive,
    required this.icon,
    required this.iconColor,
  });
}
