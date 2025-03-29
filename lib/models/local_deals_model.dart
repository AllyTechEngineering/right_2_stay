import 'package:flutter/material.dart';

class LocalDealsModel {
  final String title;
  final String description;
  final String price;
  final String image;
  final IconData icon;
  final String expirationDate;
  final String location;
  final String urlString;

  const LocalDealsModel({
    required this.title,
    required this.description,
    required this.price,
    required this.image,
    required this.icon,
    required this.expirationDate,
    required this.location,
    required this.urlString,
  });
}