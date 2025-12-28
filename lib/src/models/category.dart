
import 'package:flutter/material.dart';

class Category {
  String id;
  String name;
  String description;
  IconData icon;
  Color color;
  bool isActive;

  Category({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.color,
    this.isActive = true,
  });
}
