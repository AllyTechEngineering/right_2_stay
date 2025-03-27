import 'package:flutter/material.dart';
class DrawerItemModel {
  final IconData icon;
  final String title;
  final String route;
  final String? argument;

  const DrawerItemModel({
    required this.icon,
    required this.title,
    required this.route,
    this.argument,
  });
}