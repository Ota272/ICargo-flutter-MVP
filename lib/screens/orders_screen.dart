import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  static const _statuses = <_OrderStatus>[
    _OrderStatus(
      icon: Icons.schedule_rounded,
      title: 'В ожидании',
      subtitle: null,
      count: 3,
    ),
    _OrderStatus(
      icon: Icons.inventory_2_outlined,
      title: 'Получен на складе',
      subtitle: 'На складе в Китае',
      count: 1,
    ),
    _OrderStatus(
      icon: Icons.archive_outlined,
      title: 'Упакован',
      subtitle: null,
      count: 5,
    ),
    _OrderStatus(
      icon: Icons.local_shipping_outlined,
      title: 'Отправлено',
      subtitle: 'В пути',
      count: 8,
    ),
    _OrderStatus(
      icon: Icons.flag_outlined,
      title: 'Прошёл границу',
      subtitle: 'Прибыл в Казахстан',
      count: 2,
    ),
    _OrderStatus(
      icon: Icons.location_on_outlined,
      title: 'Прибыл в пункт выдачи',
      subtitle: null,
      count: 9,
    ),
    _OrderStatus(
      icon: Icons.task_alt_rounded,
      title: 'Получен',
      subtitle: null,
      count: 6,
      muted: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const _OrdersHeader(),
            const _ActionsRow(),
            const SizedBox(height: 4),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                itemCount: _statuses.length,
                separatorBuilder: (_, __) => const Divider(
                  height: 1,
                  thickness: 1,
                  color: AppColors.cardBorder,
                ),
                itemBuilder: (_, i) => _StatusListTile(data: _statuses[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OrdersHeader extends StatelessWidget {
  const _OrdersHeader();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(20, 12, 20, 8),
      child: Row(
        children: [
          Text(
            'Мои заказы',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionsRow extends StatelessWidget {
  const _ActionsRow();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
      child: Row(
        children: const [
          Expanded(
            child: _BigActionButton(
              icon: Icons.add_rounded,
              label: 'Новый заказ',
              isPrimary: true,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: _BigActionButton(
              icon: Icons.search_rounded,
              label: 'Поиск товара',
            ),
          ),
        ],
      ),
    );
  }
}

class _BigActionButton extends StatelessWidget {
  const _BigActionButton({
    required this.icon,
    required this.label,
    this.isPrimary = false,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isPrimary;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final bg = isPrimary ? AppColors.brandBlue : AppColors.surface;
    final fg = isPrimary ? Colors.white : AppColors.textPrimary;

    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: isPrimary ? null : Border.all(color: AppColors.cardBorder),
            boxShadow: isPrimary
                ? [
                    BoxShadow(
                      color: AppColors.brandBlue.withValues(alpha: 0.25),
                      blurRadius: 14,
                      offset: const Offset(0, 8),
                    ),
                  ]
                : null,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: isPrimary
                      ? Colors.white.withValues(alpha: 0.18)
                      : Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: isPrimary
                      ? null
                      : Border.all(color: AppColors.cardBorder),
                ),
                alignment: Alignment.center,
                child: Icon(icon, color: fg, size: 22),
              ),
              const SizedBox(height: 10),
              Text(
                label,
                style: TextStyle(
                  color: fg,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OrderStatus {
  const _OrderStatus({
    required this.icon,
    required this.title,
    required this.count,
    this.subtitle,
    this.muted = false,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final int count;
  final bool muted;
}

class _StatusListTile extends StatelessWidget {
  const _StatusListTile({required this.data});

  final _OrderStatus data;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(14),
              ),
              alignment: Alignment.center,
              child: Icon(
                data.icon,
                size: 22,
                color: data.muted ? AppColors.textMuted : AppColors.textPrimary,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    data.title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: data.muted
                          ? AppColors.textSecondary
                          : AppColors.textPrimary,
                    ),
                  ),
                  if (data.subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      data.subtitle!,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textMuted,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            _CountBadge(count: data.count, muted: data.muted),
            const SizedBox(width: 8),
            Icon(
              Icons.chevron_right_rounded,
              color: data.muted ? AppColors.textMuted : AppColors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }
}

class _CountBadge extends StatelessWidget {
  const _CountBadge({required this.count, this.muted = false});

  final int count;
  final bool muted;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: muted ? AppColors.surfaceAlt : AppColors.brandBlue,
        borderRadius: BorderRadius.circular(8),
      ),
      alignment: Alignment.center,
      child: Text(
        '$count',
        style: TextStyle(
          color: muted ? AppColors.textMuted : Colors.white,
          fontSize: 13,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}
