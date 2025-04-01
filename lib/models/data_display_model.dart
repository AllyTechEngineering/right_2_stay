import 'package:flutter/material.dart';

/// DataDisplayModel class is a model class.
///
/// It has three properties: title, icon, and urlString.
/// title is the title of the data to be displayed.
/// icon is the icon to be displayed with the title.
/// urlString is the URL to be launched when the data is clicked.
class DataDisplayModel {
  final String title;
  final IconData icon;
  final String content;
  final String? urlString;

  const DataDisplayModel({
    required this.title,
    required this.icon,
    required this.content,
    this.urlString,
  });
}
