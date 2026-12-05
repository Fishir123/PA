import 'package:flutter/material.dart';
import '../core/app_routes.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';
import '../core/widgets/sarong_widgets.dart';
import '../data/app_state.dart';
import '../data/models.dart';

class NotifikasiScreen extends StatelessWidget {
  const NotifikasiScreen({super.key});

  void _openTarget(BuildContext context, AppNotificationItem item) {
    SarongScope.of(context).markNotificationRead(item.id);
    switch (item.target) {
      case NotificationTarget.detailTiket:
        Navigator.of(context).pushNamed(
          AppRoutes.detailTiket,
          arguments: item.ticketNumber,
        );
      case NotificationTarget.rekomendasiIrban:
        Navigator.of(context).pushNamed(
          AppRoutes.rekomendasiIrban,
          arguments: item.ticketNumber,
        );
      case NotificationTarget.tindakLanjut:
        Navigator.of(context).pushNamed(
          AppRoutes.monitoringTindakLanjut,
          arguments: item.ticketNumber,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = SarongPalette.of(context);
    final state = SarongScope.of(context);
    final unreadCount = state.unreadNotificationCount;

    return Scaffold(
      body: Column(
        children: [
          SarongHeader(
            title: 'Notifikasi',
            subtitle: unreadCount > 0
                ? '$unreadCount pembaruan belum dibaca'
                : 'Semua pembaruan telah dibaca',
            onBack: () => Navigator.of(context).maybePop(),
            trailing: InkWell(
              borderRadius: AppSpacing.brSm,
              onTap: unreadCount > 0 ? state.markAllNotificationsRead : null,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 6,
                  vertical: 4,
                ),
                child: Text(
                  'Tandai Dibaca',
                  style: AppTypography.labelMd(
                    color: unreadCount > 0 ? p.primary : p.outline,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(AppSpacing.pageMargin),
              itemCount: state.notifications.length,
              separatorBuilder: (_, _) =>
                  const SizedBox(height: AppSpacing.gutterMd),
              itemBuilder: (context, index) {
                final item = state.notifications[index];
                late final IconData iconData;
                late final Color iconBg;
                late final Color iconFg;

                switch (item.target) {
                  case NotificationTarget.detailTiket:
                    iconData = Icons.verified_outlined;
                    iconBg = AppColors.infoContainer;
                    iconFg = AppColors.onInfoContainer;
                  case NotificationTarget.rekomendasiIrban:
                    iconData = Icons.account_tree_outlined;
                    iconBg = p.secondaryContainer;
                    iconFg = p.primary;
                  case NotificationTarget.tindakLanjut:
                    iconData = Icons.analytics_outlined;
                    iconBg = p.surfaceContainer;
                    iconFg = p.onSurfaceVariant;
                }

                return SarongCard(
                  backgroundColor: item.unread
                      ? p.secondaryContainer.withValues(alpha: 0.4)
                      : p.surfaceContainerLowest,
                  borderColor: item.unread
                      ? p.primary.withValues(alpha: 0.3)
                      : p.outlineVariant,
                  onTap: () => _openTarget(context, item),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: iconBg,
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: Icon(iconData, size: 20, color: iconFg),
                      ),
                      const SizedBox(width: AppSpacing.gutterMd),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    item.title,
                                    style: AppTypography.titleMd(
                                      color: p.onSurface,
                                    ),
                                  ),
                                ),
                                if (item.unread)
                                  Container(
                                    width: 10,
                                    height: 10,
                                    decoration: const BoxDecoration(
                                      color: AppColors.accent,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              item.message,
                              style: AppTypography.bodyMd(
                                color: p.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              item.timestamp,
                              style: AppTypography.monoSm(
                                color: p.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
