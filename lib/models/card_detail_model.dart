import 'package:flutter/material.dart';

/// CardDetailModel class is a model class.
/// It has four properties: title, subtitle, icon, and content.
/// title is the title of the card.
/// subtitle is the subtitle of the card.
/// icon is the icon to be displayed with the title.
/// content is the content of the card.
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
