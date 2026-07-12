import 'package:flutter/material.dart';

class StatusBar extends StatelessWidget {
  final int streak;
  final int points;
  final int badgeCount;

  const StatusBar({
    super.key,
    required this.streak,
    required this.points,
    required this.badgeCount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Theme.of(context).colorScheme.primaryContainer,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _Stat(
            icon: Icons.local_fire_department,
            label: 'Streak',
            value: '$streak',
          ),
          _Stat(icon: Icons.star, label: 'Points', value: '$points'),
          _Stat(
            icon: Icons.emoji_events,
            label: 'Badges',
            value: '$badgeCount',
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _Stat({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon),
        Text(value, style: Theme.of(context).textTheme.titleLarge),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
