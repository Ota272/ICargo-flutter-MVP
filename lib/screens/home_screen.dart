import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/brand_logo.dart';
import '../widgets/info_pill_card.dart';
import '../widgets/promo_banner.dart';
import '../widgets/section_title.dart';
import '../widgets/service_tile.dart';
import '../widgets/socials_row.dart';
import '../widgets/status_summary_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const _services = <_ServiceData>[
    _ServiceData(Icons.location_on_outlined, 'Адрес склада\nв Китае'),
    _ServiceData(Icons.local_offer_outlined, 'Коммерческий\nтариф'),
    _ServiceData(Icons.local_shipping_outlined, 'Доставка\nдо двери'),
    _ServiceData(Icons.school_outlined, 'Обучение'),
    _ServiceData(Icons.store_mall_directory_outlined, 'Пункт\nвыдачи'),
    _ServiceData(Icons.support_agent_outlined, 'Гид'),
  ];

  static const _socials = <SocialItem>[
    SocialItem(
      icon: Icons.camera_alt_outlined,
      color: Color(0xFFE1306C),
      label: 'Instagram',
    ),
    SocialItem(
      icon: Icons.chat_bubble_outline,
      color: Color(0xFF25D366),
      label: 'WhatsApp',
    ),
    SocialItem(
      icon: Icons.send_rounded,
      color: Color(0xFF2AABEE),
      label: 'Telegram',
    ),
    SocialItem(
      icon: Icons.music_note_outlined,
      color: Color(0xFF111111),
      label: 'TikTok',
    ),
    SocialItem(
      icon: Icons.play_arrow_rounded,
      color: Color(0xFFFF0033),
      label: 'YouTube',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(0, 8, 0, 24),
          children: [
            const _Header(),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: const PromoBanner(
                title: 'Скидка',
                discount: '35% Off',
                ctaLabel: 'Получить',
              ),
            ),
            const SizedBox(height: 16),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: _DeliveryCostRow(),
            ),
            const SizedBox(height: 18),
            const SectionTitle(title: 'Сервисы'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.fromLTRB(8, 12, 8, 12),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: GridView.count(
                  crossAxisCount: 3,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  childAspectRatio: 1,
                  children: [
                    for (final s in _services)
                      ServiceTile(icon: s.icon, label: s.label),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            const SectionTitle(title: 'Информация о заказе'),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: _OrdersSummary(),
            ),
            const SizedBox(height: 24),
            const SectionTitle(title: 'Мы в соцсетях'),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: SocialsRow(items: _socials),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

class _ServiceData {
  const _ServiceData(this.icon, this.label);
  final IconData icon;
  final String label;
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.black,
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: const BrandLogo(fontSize: 16, onDark: true),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Добро пожаловать',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                BrandLogo(fontSize: 22),
              ],
            ),
          ),
          _IconButton(icon: Icons.notifications_none_rounded, onTap: () {}),
          const SizedBox(width: 8),
          _IconButton(icon: Icons.qr_code_scanner_rounded, onTap: () {}),
        ],
      ),
    );
  }
}

class _IconButton extends StatelessWidget {
  const _IconButton({required this.icon, this.onTap});

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkResponse(
      radius: 24,
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.center,
        child: Icon(icon, size: 20, color: AppColors.textPrimary),
      ),
    );
  }
}

class _DeliveryCostRow extends StatelessWidget {
  const _DeliveryCostRow();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
          child: InfoPillCard(
            icon: Icons.local_shipping_outlined,
            title: 'Доставка',
            subtitle: 'Срок: 8–15 дней',
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: InfoPillCard(
            icon: Icons.attach_money_rounded,
            title: 'Стоимость',
            subtitle: 'За кг \$4–4.2',
          ),
        ),
      ],
    );
  }
}

class _OrdersSummary extends StatelessWidget {
  const _OrdersSummary();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Row(
        children: [
          Expanded(
            child: StatusSummaryCard(
              icon: Icons.inventory_2_outlined,
              count: 4,
              label: 'Получен на складе',
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: StatusSummaryCard(
              icon: Icons.local_shipping_outlined,
              count: 2,
              label: 'Отправлено\n(в пути)',
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: StatusSummaryCard(
              icon: Icons.archive_outlined,
              count: 8,
              label: 'Прибыл в пункт выдачи',
            ),
          ),
        ],
      ),
    );
  }
}
