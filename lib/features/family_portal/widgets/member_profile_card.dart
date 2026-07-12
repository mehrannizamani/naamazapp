import 'package:flutter/material.dart';

class MemberProfileCard extends StatelessWidget {
  final String name;
  final Color avatarColor;
  final IconData avatarIcon;
  final VoidCallback onTap;

  const MemberProfileCard({
    super.key,
    required this.name,
    required this.avatarColor,
    required this.avatarIcon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 32,
                backgroundColor: avatarColor,
                child: Icon(avatarIcon, color: Colors.white, size: 32),
              ),
              const SizedBox(height: 8),
              Text(
                name,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
