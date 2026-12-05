import 'package:flutter/material.dart';
import '../core/app_routes.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';
import '../core/widgets/sarong_widgets.dart';
import '../data/app_state.dart';

class RekomendasiIrbanScreen extends StatelessWidget {
  final String? ticketNumber;

  const RekomendasiIrbanScreen({super.key, this.ticketNumber});

  @override
  Widget build(BuildContext context) {
    final p = SarongPalette.of(context);
    final ticket = SarongScope.of(context).ticketByNumber(ticketNumber);
    final rules = ticket.ruleSteps.isNotEmpty
        ? ticket.ruleSteps
        : SarongScope.of(context).primaryTicket.ruleSteps;

    return Scaffold(
      body: Column(
        children: [
          SarongHeader(
            title: 'Rekomendasi Penugasan',
            subtitle: '${ticket.ticketNumber} • Forward Chaining',
            monoSubtitle: true,
            onBack: () => Navigator.of(context).maybePop(),
            trailing: PopupMenuButton<String>(
              tooltip: 'Simulasi State & Verifikasi',
              icon: Icon(Icons.more_vert_rounded, color: p.onSurfaceVariant),
              onSelected: (val) {
                if (val == 'conflict') {
                  Navigator.of(context).pushNamed(
                    AppRoutes.konflikAturan,
                    arguments: 'TKT-2026-00126',
                  );
                } else if (val == 'fallback') {
                  Navigator.of(context).pushNamed(
                    AppRoutes.fallbackAturan,
                    arguments: 'TKT-2026-00127',
                  );
                } else if (val == 'admin') {
                  Navigator.of(context).pushNamed(
                    AppRoutes.adminVerifikasi,
                    arguments: ticket.ticketNumber,
                  );
                }
              },
              itemBuilder: (_) => const [
                PopupMenuItem(
                  value: 'admin',
                  child: Text('Panel Verifikasi Petugas'),
                ),
                PopupMenuItem(
                  value: 'conflict',
                  child: Text('Lihat State Konflik Aturan'),
                ),
                PopupMenuItem(
                  value: 'fallback',
                  child: Text('Lihat State Fallback'),
                ),
              ],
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
                // Hasil Analisis Sistem
                Text(
                  'Hasil Analisis Sistem',
                  style: AppTypography.labelMd(color: p.onSurfaceVariant),
                ),
                const SizedBox(height: AppSpacing.gutterSm),
                Container(
                  padding: const EdgeInsets.all(AppSpacing.gutterLg),
                  decoration: BoxDecoration(
                    color: AppColors.lightPrimary,
                    borderRadius: AppSpacing.brLg,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.lightPrimaryContainer,
                              borderRadius: AppSpacing.brFull,
                              border: Border.all(
                                color: AppColors.lightOnPrimary
                                    .withValues(alpha: 0.2),
                              ),
                            ),
                            child: Text(
                              'Rekomendasi Sistem',
                              style: AppTypography.labelSm(
                                color: AppColors.lightOnPrimaryContainer,
                              ),
                            ),
                          ),
                          Icon(
                            Icons.account_tree_outlined,
                            size: 22,
                            color: AppColors.lightOnPrimary
                                .withValues(alpha: 0.8),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.gutterMd),
                      Text(
                        ticket.recommendedIrban,
                        style: AppTypography.headlineMd(
                          color: AppColors.lightOnPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Rekomendasi berdasarkan kategori kasus dan kewenangan yang sesuai.',
                        style: AppTypography.bodyMd(
                          color: AppColors.lightOnPrimary
                              .withValues(alpha: 0.9),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.gutterMd),
                      Container(
                        padding: const EdgeInsets.only(
                          top: AppSpacing.gutterSm,
                        ),
                        decoration: BoxDecoration(
                          border: Border(
                            top: BorderSide(
                              color: AppColors.lightOnPrimary
                                  .withValues(alpha: 0.2),
                            ),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: Text(
                                'Status Verifikasi',
                                style: AppTypography.bodySm(
                                  color: AppColors.lightOnPrimary
                                      .withValues(alpha: 0.8),
                                ),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.gutterSm),
                            Flexible(
                              child: Text(
                                ticket.recommendationVerificationStatus,
                                textAlign: TextAlign.right,
                                style: AppTypography.labelMd(
                                  color: AppColors.lightOnPrimary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.section),

                // Warning Card (Mandatory Business Rule)
                const SarongAlert(
                  variant: SarongAlertVariant.warning,
                  title: 'Rekomendasi Sistem',
                  message:
                      'Rekomendasi yang diberikan merupakan bantuan penugasan berdasarkan aturan sistem dan tetap harus diverifikasi oleh petugas yang berwenang.',
                ),

                const SizedBox(height: AppSpacing.section),

                // Jejak Inferensi Forward Chaining
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Jejak Inferensi',
                      style: AppTypography.titleMd(color: p.onSurface),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: p.secondaryContainer,
                        borderRadius: AppSpacing.brSm,
                      ),
                      child: Text(
                        'IF–THEN',
                        style: AppTypography.monoSm(color: p.primary),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.gutterMd),

                // Node 1: Fakta Awal
                SarongCard(
                  padding: const EdgeInsets.all(AppSpacing.gutterMd),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Fakta Awal',
                        style: AppTypography.labelSm(color: p.primary),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        ticket.initialFact,
                        style: AppTypography.monoMd(
                          color: p.onSurface,
                          tabular: false,
                        ),
                      ),
                    ],
                  ),
                ),

                // Rule Steps
                ...rules.map((rule) {
                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Icon(
                          Icons.arrow_downward_rounded,
                          size: 20,
                          color: p.primary,
                        ),
                      ),
                      SarongCard(
                        padding: const EdgeInsets.all(AppSpacing.gutterMd),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              rule.label,
                              style: AppTypography.labelSm(
                                color: p.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Container(
                              width: double.infinity,
                              padding:
                                  const EdgeInsets.all(AppSpacing.gutterSm),
                              decoration: BoxDecoration(
                                color: p.surfaceContainerLow,
                                borderRadius: AppSpacing.brSm,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  RichText(
                                    text: TextSpan(
                                      style: AppTypography.monoSm(
                                        color: p.onSurface,
                                        tabular: false,
                                      ),
                                      children: [
                                        TextSpan(
                                          text: 'IF ',
                                          style: AppTypography.monoSm(
                                            color: p.primary,
                                            tabular: false,
                                          ).copyWith(
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        TextSpan(text: rule.ifCondition),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  RichText(
                                    text: TextSpan(
                                      style: AppTypography.monoSm(
                                        color: p.onSurface,
                                        tabular: false,
                                      ),
                                      children: [
                                        TextSpan(
                                          text: 'THEN ',
                                          style: AppTypography.monoSm(
                                            color: p.primary,
                                            tabular: false,
                                          ).copyWith(
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        TextSpan(text: rule.thenResult),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                }),

                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 4),
                  child: Center(
                    child: Icon(
                      Icons.arrow_downward_rounded,
                      size: 20,
                      color: AppColors.success,
                    ),
                  ),
                ),

                // Node Final: Hasil Inferensi
                SarongCard(
                  backgroundColor: AppColors.successContainer,
                  borderColor: AppColors.success.withValues(alpha: 0.3),
                  padding: const EdgeInsets.all(AppSpacing.gutterMd),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hasil Inferensi',
                        style: AppTypography.labelSm(
                          color: AppColors.onSuccessContainer,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        ticket.finalInferenceResult.isNotEmpty
                            ? ticket.finalInferenceResult
                            : 'Rekomendasi: ${ticket.recommendedIrban}',
                        style: AppTypography.titleMd(
                          color: AppColors.onSuccessContainer,
                        ),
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
