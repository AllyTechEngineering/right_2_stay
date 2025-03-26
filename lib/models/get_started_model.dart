import 'package:flutter/material.dart';

class GetStartedModel {
  final Color color;
  final IconData icon;
  final String title;
  final String subtitle;
  final void Function(BuildContext) onTap;

  GetStartedModel({
    required this.color,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });
}