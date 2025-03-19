import 'package:flutter/material.dart';

class CategoryModel {
  final String menu;
  final String title;
  final IconData icon;
  final String content;
  final String urlString;

  const CategoryModel({
    required this.menu,
    required this.title,
    required this.icon,
    required this.content,
    required this.urlString,
  });
}