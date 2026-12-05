import 'package:flutter/material.dart';
import '../core/app_routes.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';
import '../core/widgets/sarong_widgets.dart';
import '../data/app_state.dart';
import '../data/models.dart';

class DetailTiketScreen extends StatelessWidget {
  final String? ticketNumber;

  const DetailTiketScreen({super.key, this.ticketNumber});

  void _openRekomendasi(BuildContext context, ConsultationTicket ticket) {
    switch (ticket.inferenceState) {
      case InferenceStateType.normal:
        Navigator.of(context).pushNamed(
          AppRoutes.rekomendasiIrban,
          arguments: ticket.ticketNumber,
        );
      case InferenceStateType.conflict:
        Navigator.of(context).pushNamed(
          AppRoutes.konflikAturan,
          arguments: ticket.ticketNumber,
        );
      case InferenceStateType.fallback:
        Navigator.of(context).pushNamed(
          AppRoutes.fallbackAturan,
          arguments: ticket.ticketNumber,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = SarongPalette.of(context);
    final ticket = SarongScope.of(context).ticketByNumber(ticketNumber);

    return Scaffold(
      body: Column(
        children: [
          SarongHeader(
            title: ticket.ticketNumber,
            subtitle: 'Detail Tiket Konsultasi',
            monoTitle: true,
            onBack: () => Navigator.of(context).maybePop(),
            trailing: SarongStatusBadge(
              label: ticket.statusLabel,
              variant: ticket.statusVariant,
              compact: true,
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.pageMargin,
                AppSpacing.gutterLg,
                AppSpacing.pageMargin,
                AppSpacing.gutterXl,
              ),
              children: [
                // Ticket Metadata Card
                SarongCard(
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: _MetadataCell(
                              label: 'Kategori',
                              value: ticket.category,
                              valueStyle:
                                  AppTypography.titleMd(color: p.onSurface),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.gutterMd),
                          Expanded(
                            child: _MetadataCell(
                              label: 'Tanggal',
                              value: ticket.date,
                              valueStyle: AppTypography.bodyMd(
                                color: p.onSurface,
                                tabular: true,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.gutterMd),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: _MetadataCell(
                              label: 'Prioritas',
                              value: ticket.priority,
                              valueStyle:
                                  AppTypography.bodyMd(color: p.onSurface),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.gutterMd),
                          Expanded(
                            child: InkWell(
                              borderRadius: AppSpacing.brSm,
                              onTap: () => Navigator.of(context).pushNamed(
                                AppRoutes.monitoringSla,
                                arguments: ticket.ticketNumber,
                              ),
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 2),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          'SLA',
                                          style: AppTypography.labelSm(
                                            color: p.onSurfaceVariant,
                                          ),
                                        ),
                                        const SizedBox(width: 4),
                                        const Icon(
                                          Icons.open_in_new_rounded,
                                          size: 12,
                                          color: AppColors.success,
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      ticket.slaSummaryLabel,
                                      style: AppTypography.bodyMd(
                                        color: AppColors.success,
                                        weight: 500,
                                        tabular: true,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.section),

                // Navigation Links to Forward Chaining & Tindak Lanjut & SLA
                SarongCard(
                  backgroundColor: p.secondaryContainer.withValues(alpha: 0.5),
                  borderColor: p.primary.withValues(alpha: 0.3),
                  padding: const EdgeInsets.all(AppSpacing.gutterMd),
                  onTap: () => _openRekomendasi(context, ticket),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: p.primary,
                          borderRadius: AppSpacing.brMd,
                        ),
                        alignment: Alignment.center,
                        child: Icon(
                          Icons.account_tree_outlined,
                          size: 20,
                          color: p.onPrimary,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterMd),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Rekomendasi Irban',
                              style: AppTypography.titleMd(color: p.onSurface),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Lihat analisis Forward Chaining & jejak inferensi',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.bodySm(
                                color: p.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.chevron_right_rounded,
                        size: 20,
                        color: p.primary,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterSm),
                SarongCard(
                  padding: const EdgeInsets.all(AppSpacing.gutterMd),
                  onTap: () => Navigator.of(context).pushNamed(
                    AppRoutes.monitoringTindakLanjut,
                    arguments: ticket.ticketNumber,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: p.surfaceContainer,
                          borderRadius: AppSpacing.brMd,
                        ),
                        alignment: Alignment.center,
                        child: Icon(
                          Icons.analytics_outlined,
                          size: 20,
                          color: p.primary,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterMd),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Monitoring Tindak Lanjut',
                              style: AppTypography.titleMd(color: p.onSurface),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Pantau catatan petugas & tindakan lanjutan',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.bodySm(
                                color: p.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.chevron_right_rounded,
                        size: 20,
                        color: p.outline,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterSm),
                SarongCard(
                  padding: const EdgeInsets.all(AppSpacing.gutterMd),
                  onTap: () => Navigator.of(context).pushNamed(
                    AppRoutes.monitoringSla,
                    arguments: ticket.ticketNumber,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.successContainer,
                          borderRadius: AppSpacing.brMd,
                        ),
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.schedule_rounded,
                          size: 20,
                          color: AppColors.onSuccessContainer,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterMd),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Monitoring SLA Layanan',
                              style: AppTypography.titleMd(color: p.onSurface),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Sisa waktu penyelesaian: ${ticket.slaRemaining}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.bodySm(
                                color: p.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.chevron_right_rounded,
                        size: 20,
                        color: p.outline,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.section),

                // Vertical Timeline
                Text(
                  'Timeline Proses',
                  style: AppTypography.titleMd(color: p.onSurface),
                ),
                const SizedBox(height: AppSpacing.gutterMd),
                SarongCard(
                  child: Column(
                    children: List.generate(ticket.timeline.length, (i) {
                      final item = ticket.timeline[i];
                      final isLast = i == ticket.timeline.length - 1;
                      final nextItem =
                          !isLast ? ticket.timeline[i + 1] : null;
                      return _TimelineRow(
                        item: item,
                        isLast: isLast,
                        nextStatus: nextItem?.status,
                      );
                    }),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MetadataCell extends StatelessWidget {
  final String label;
  final String value;
  final TextStyle valueStyle;

  const _MetadataCell({
    required this.label,
    required this.value,
    required this.valueStyle,
  });

  @override
  Widget build(BuildContext context) {
    final p = SarongPalette.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTypography.labelSm(color: p.onSurfaceVariant)),
        const SizedBox(height: 2),
        Text(value, style: valueStyle),
      ],
    );
  }
}

class _TimelineRow extends StatelessWidget {
  final TimelineItem item;
  final bool isLast;
  final TimelineNodeStatus? nextStatus;

  const _TimelineRow({
    required this.item,
    required this.isLast,
    this.nextStatus,
  });

  @override
  Widget build(BuildContext context) {
    final p = SarongPalette.of(context);

    Widget node;
    switch (item.status) {
      case TimelineNodeStatus.done:
        node = Container(
          width: 24,
          height: 24,
          decoration: const BoxDecoration(
            color: AppColors.successContainer,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: const Icon(
            Icons.check_rounded,
            size: 16,
            color: AppColors.success,
          ),
        );
      case TimelineNodeStatus.active:
        node = Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: p.primary,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: p.onPrimary,
              shape: BoxShape.circle,
            ),
          ),
        );
      case TimelineNodeStatus.pending:
        node = Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: p.surfaceContainerLowest,
            shape: BoxShape.circle,
            border: Border.all(color: p.outlineVariant, width: 2),
          ),
        );
    }

    Color lineColor = p.outlineVariant;
    if (item.status == TimelineNodeStatus.done) {
      lineColor = nextStatus == TimelineNodeStatus.active
          ? p.primary
          : AppColors.success;
    }

    final titleColor = item.status == TimelineNodeStatus.active
        ? p.primary
        : item.status == TimelineNodeStatus.done
            ? p.onSurface
            : p.onSurfaceVariant;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              node,
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    color: lineColor,
                  ),
                ),
            ],
          ),
          const SizedBox(width: AppSpacing.gutterMd),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                bottom: isLast ? 0 : AppSpacing.gutterLg,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          item.title,
                          style: AppTypography.titleMd(color: titleColor),
                        ),
                      ),
                      if (item.time != null)
                        Text(
                          item.time!,
                          style: AppTypography.monoSm(
                            color: item.status == TimelineNodeStatus.active
                                ? p.primary
                                : p.onSurfaceVariant,
                          ),
                        ),
                    ],
                  ),
                  if (item.date != null) ...[
                    const SizedBox(height: 1),
                    Text(
                      item.date!,
                      style: AppTypography.bodySm(
                        color: p.onSurfaceVariant,
                        tabular: true,
                      ),
                    ),
                  ],
                  const SizedBox(height: 4),
                  Text(
                    item.description,
                    style: AppTypography.bodySm(color: p.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
