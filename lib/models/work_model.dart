import 'package:flutter/material.dart';

/// WorkModel class is a model class.
/// It has four properties: title, subtitle, icon, and content.
/// title is the title of the card.
/// subtitle is the subtitle of the card.
/// icon is the icon to be displayed with the title.
/// content is the content of the card.
class WorkModel {
  final String menu;
  final String title;
  final IconData icon;
  final String content;
  final String urlString;

  const WorkModel({
    required this.menu,
    required this.title,
    required this.icon,
    required this.content,
    required this.urlString,
  });
}