import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class SocialItem {
  const SocialItem({
    required this.icon,
    required this.color,
    required this.label,
    this.onTap,
  });

  final IconData icon;
  final Color color;
  final String label;
  final VoidCallback? onTap;
}

class SocialsRow extends StatelessWidget {
  const SocialsRow({super.key, required this.items});

  final List<SocialItem> items;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        for (final item in items)
          _SocialBubble(item: item),
      ],
    );
  }
}

class _SocialBubble extends StatelessWidget {
  const _SocialBubble({required this.item});

  final SocialItem item;

  @override
  Widget build(BuildContext context) {
    return InkResponse(
      radius: 36,
      onTap: item.onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: item.color,
              boxShadow: [
                BoxShadow(
                  color: item.color.withValues(alpha: 0.30),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            alignment: Alignment.center,
            child: Icon(item.icon, color: Colors.white, size: 22),
          ),
          const SizedBox(height: 6),
          Text(
            item.label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
