import 'package:flutter/material.dart';

class CategoryModel {
  final String title;
  final String? subtitle;
  final IconData icon;
  final String content;
  final String? urlString;

  const CategoryModel({
    required this.title,
    this.subtitle,
    required this.icon,
    required this.content,
    this.urlString,
  });
}
