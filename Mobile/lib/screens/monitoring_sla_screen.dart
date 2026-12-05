import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';
import '../core/widgets/sarong_widgets.dart';
import '../data/app_state.dart';

class MonitoringSlaScreen extends StatelessWidget {
  final String? ticketNumber;

  const MonitoringSlaScreen({super.key, this.ticketNumber});

  @override
  Widget build(BuildContext context) {
    final p = SarongPalette.of(context);
    final ticket = SarongScope.of(context).ticketByNumber(ticketNumber);

    return Scaffold(
      body: Column(
        children: [
          SarongHeader(
            title: 'SLA Konsultasi',
            subtitle: ticket.ticketNumber,
            monoSubtitle: true,
            onBack: () => Navigator.of(context).maybePop(),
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
                // Main SLA Countdown Hero Card
                SarongCard(
                  padding: const EdgeInsets.all(AppSpacing.gutterXl),
                  child: Column(
                    children: [
                      Text(
                        'Sisa Waktu Penyelesaian',
                        style:
                            AppTypography.labelMd(color: p.onSurfaceVariant),
                      ),
                      const SizedBox(height: AppSpacing.gutterMd),
                      Text(
                        ticket.slaRemaining,
                        textAlign: TextAlign.center,
                        style: AppTypography.displayLgMobile(
                          color: p.primary,
                          tabular: true,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.gutterMd),
                      SarongStatusBadge(
                        label: ticket.slaBadgeLabel,
                        variant: ticket.slaBadgeVariant,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.section),

                // Rincian Waktu Layanan
                SarongCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Rincian Waktu Layanan',
                        style: AppTypography.titleMd(color: p.onSurface),
                      ),
                      const SizedBox(height: AppSpacing.gutterMd),
                      _SlaDetailRow(
                        label: 'Waktu Pengajuan',
                        value: ticket.submittedAtTime,
                        valueStyle: AppTypography.monoSm(color: p.onSurface),
                      ),
                      _SlaDetailRow(
                        label: 'Batas Respons',
                        value: ticket.responseDeadline,
                        valueStyle: AppTypography.monoSm(color: p.onSurface),
                      ),
                      _SlaDetailRow(
                        label: 'Waktu Respons Aktual',
                        value: ticket.actualResponseTime,
                        valueStyle:
                            AppTypography.monoSm(color: AppColors.success),
                      ),
                      _SlaDetailRow(
                        label: 'Status SLA',
                        value: ticket.slaStatusText,
                        valueStyle:
                            AppTypography.labelMd(color: AppColors.success),
                        isLast: true,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.section),

                // Indikator Kondisi SLA Reference
                Text(
                  'Indikator Kondisi SLA',
                  style: AppTypography.titleMd(color: p.onSurface),
                ),
                const SizedBox(height: AppSpacing.gutterSm),
                SarongCard(
                  padding: const EdgeInsets.all(AppSpacing.gutterMd),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Flexible(
                            child: SarongStatusBadge(
                              label: 'Dalam SLA',
                              variant: SarongBadgeVariant.success,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.gutterSm),
                          Flexible(
                            child: Text(
                              'Sisa waktu > 6 jam',
                              textAlign: TextAlign.right,
                              style: AppTypography.bodySm(
                                color: p.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: AppSpacing.gutterSm,
                        ),
                        child: Divider(height: 1),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Flexible(
                            child: SarongStatusBadge(
                              label: 'Mendekati Batas',
                              variant: SarongBadgeVariant.waiting,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.gutterSm),
                          Flexible(
                            child: Text(
                              'Sisa waktu ≤ 6 jam',
                              textAlign: TextAlign.right,
                              style: AppTypography.bodySm(
                                color: p.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: AppSpacing.gutterSm,
                        ),
                        child: Divider(height: 1),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Flexible(
                            child: SarongStatusBadge(
                              label: 'Melewati SLA',
                              variant: SarongBadgeVariant.error,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.gutterSm),
                          Flexible(
                            child: Text(
                              'Melebihi batas respons',
                              textAlign: TextAlign.right,
                              style: AppTypography.bodySm(
                                color: p.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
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

class _SlaDetailRow extends StatelessWidget {
  final String label;
  final String value;
  final TextStyle valueStyle;
  final bool isLast;

  const _SlaDetailRow({
    required this.label,
    required this.value,
    required this.valueStyle,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    final p = SarongPalette.of(context);
    return Container(
      padding: EdgeInsets.only(
        top: AppSpacing.gutterSm,
        bottom: isLast ? 0 : AppSpacing.gutterSm,
      ),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: p.outlineVariant)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              label,
              style: AppTypography.bodyMd(color: p.onSurfaceVariant),
            ),
          ),
          const SizedBox(width: AppSpacing.gutterSm),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: valueStyle,
            ),
          ),
        ],
      ),
    );
  }
}
