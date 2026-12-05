import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';
import '../core/widgets/sarong_widgets.dart';
import '../data/app_state.dart';

class MonitoringTindakLanjutScreen extends StatelessWidget {
  final String? ticketNumber;

  const MonitoringTindakLanjutScreen({super.key, this.ticketNumber});

  @override
  Widget build(BuildContext context) {
    final p = SarongPalette.of(context);
    final ticket = SarongScope.of(context).ticketByNumber(ticketNumber);
    final stageIndex = ticket.progressStage6.clamp(1, 6);

    return Scaffold(
      body: Column(
        children: [
          SarongHeader(
            title: 'Tindak Lanjut',
            subtitle: ticket.ticketNumber,
            monoSubtitle: true,
            onBack: () => Navigator.of(context).maybePop(),
            trailing: const SarongStatusBadge(
              label: 'Tindak Lanjut',
              variant: SarongBadgeVariant.process,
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
                // 6-Stage Progress Card
                SarongCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Progres Konsultasi',
                        style: AppTypography.titleMd(color: p.onSurface),
                      ),
                      const SizedBox(height: AppSpacing.gutterMd),
                      Row(
                        children: List.generate(6, (i) {
                          Color segColor;
                          if (i < stageIndex - 1) {
                            segColor = AppColors.success;
                          } else if (i == stageIndex - 1) {
                            segColor = stageIndex == 6
                                ? AppColors.success
                                : p.primary;
                          } else {
                            segColor = p.surfaceContainerHigh;
                          }
                          return Expanded(
                            child: Container(
                              margin: EdgeInsets.only(right: i < 5 ? 4 : 0),
                              height: 6,
                              decoration: BoxDecoration(
                                color: segColor,
                                borderRadius: AppSpacing.brFull,
                              ),
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 6),
                      RichText(
                        text: TextSpan(
                          style: AppTypography.bodySm(
                            color: p.onSurfaceVariant,
                          ),
                          children: [
                            TextSpan(text: 'Tahap $stageIndex dari 6: '),
                            TextSpan(
                              text: ticket.currentStageName,
                              style: AppTypography.bodySm(
                                color: p.primary,
                                weight: 700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.section),

                // Tindakan yang Diperlukan
                Text(
                  'Tindakan yang Diperlukan',
                  style: AppTypography.titleMd(color: p.onSurface),
                ),
                const SizedBox(height: AppSpacing.gutterMd),
                SarongCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              ticket.followUpTitle,
                              style: AppTypography.titleMd(color: p.onSurface),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.gutterSm),
                          SarongStatusBadge(
                            label: ticket.followUpStatus,
                            variant: ticket.followUpStatus == 'Selesai'
                                ? SarongBadgeVariant.success
                                : SarongBadgeVariant.process,
                            showDot: false,
                            compact: true,
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.gutterMd),
                      Text(
                        ticket.followUpDescription,
                        style: AppTypography.bodyMd(color: p.onSurfaceVariant),
                      ),
                      const SizedBox(height: AppSpacing.gutterMd),
                      Container(
                        padding:
                            const EdgeInsets.only(top: AppSpacing.gutterSm),
                        decoration: BoxDecoration(
                          border: Border(
                            top: BorderSide(color: p.outlineVariant),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                'Batas Waktu (Deadline)',
                                style: AppTypography.labelSm(
                                  color: p.onSurfaceVariant,
                                ),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.gutterSm),
                            Flexible(
                              child: Text(
                                ticket.deadlineDate,
                                textAlign: TextAlign.right,
                                style: AppTypography.monoSm(color: p.error),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.section),

                // Catatan Per Tahap
                Text(
                  'Catatan Per Tahap',
                  style: AppTypography.titleMd(color: p.onSurface),
                ),
                const SizedBox(height: AppSpacing.gutterMd),
                ...ticket.stageNotes.map((note) {
                  return Padding(
                    padding:
                        const EdgeInsets.only(bottom: AppSpacing.gutterSm),
                    child: SarongCard(
                      padding: const EdgeInsets.all(AppSpacing.gutterMd),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  note.title,
                                  style: AppTypography.titleMd(
                                    color: p.onSurface,
                                  ),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.successContainer,
                                  borderRadius: AppSpacing.brFull,
                                ),
                                child: Text(
                                  note.statusLabel,
                                  style: AppTypography.labelSm(
                                    color: AppColors.success,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            note.dateAndActor,
                            style: AppTypography.bodySm(
                              color: p.onSurfaceVariant,
                              tabular: true,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            note.note,
                            style: AppTypography.bodyMd(color: p.onSurface),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
