import 'package:flutter/material.dart';

class CardDetailModel {
  final String title;
  final String subtitle;
  final IconData icon;
  final String content;

  const CardDetailModel({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.content,
  });
}
