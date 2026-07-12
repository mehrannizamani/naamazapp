import 'package:flutter/material.dart';

/// Generated avatars: a member picks a color + icon from this fixed palette,
/// rendered as a colored CircleAvatar. No external image assets needed.
class AvatarPalette {
  AvatarPalette._();

  static const List<Color> colors = [
    Color(0xFF2E7D32),
    Color(0xFF1565C0),
    Color(0xFF6A1B9A),
    Color(0xFFAD1457),
    Color(0xFFEF6C00),
    Color(0xFF00838F),
    Color(0xFF4E342E),
    Color(0xFF283593),
  ];

  static const Map<String, IconData> icons = {
    'person': Icons.person,
    'star': Icons.star,
    'moon': Icons.nightlight_round,
    'sun': Icons.wb_sunny,
    'book': Icons.menu_book,
    'heart': Icons.favorite,
    'mosque': Icons.mosque,
    'child': Icons.face,
  };

  static IconData iconFor(String key) => icons[key] ?? Icons.person;
}
