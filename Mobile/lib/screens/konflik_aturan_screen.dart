import 'package:flutter/material.dart';
import '../core/app_routes.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';
import '../core/widgets/sarong_widgets.dart';
import '../data/app_state.dart';
import '../data/models.dart';

class KonflikAturanScreen extends StatelessWidget {
  final String? ticketNumber;

  const KonflikAturanScreen({super.key, this.ticketNumber});

  @override
  Widget build(BuildContext context) {
    final p = SarongPalette.of(context);
    final state = SarongScope.of(context);
    final ticket = state.ticketByNumber(ticketNumber ?? 'TKT-2026-00126');

    final candidates = ticket.conflictCandidates.isNotEmpty
        ? ticket.conflictCandidates
        : const [
            ConflictCandidate(
              ruleLabel: 'Aturan A',
              candidateTitle: 'Irban Bidang Keuangan (Irban A)',
              ruleExpression:
                  'IF kategori = Pengadaan & nilai_anggaran = Tinggi THEN kandidat = Irban A',
            ),
            ConflictCandidate(
              ruleLabel: 'Aturan B',
              candidateTitle: 'Irban Bidang Pemerintahan (Irban B)',
              ruleExpression:
                  'IF objek = Pemerintah Desa THEN kandidat = Irban B',
            ),
          ];

    return Scaffold(
      body: Column(
        children: [
          SarongHeader(
            title: 'Rekomendasi Penugasan',
            subtitle: '${ticket.ticketNumber} • State Konflik',
            monoSubtitle: true,
            onBack: () => Navigator.of(context).maybePop(),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.pageMargin,
                AppSpacing.gutterXl,
                AppSpacing.pageMargin,
                AppSpacing.gutterXl,
              ),
              children: [
                // Conflict Header Banner
                Container(
                  padding: const EdgeInsets.all(AppSpacing.gutterLg),
                  decoration: BoxDecoration(
                    color: AppColors.warningContainer,
                    borderRadius: AppSpacing.brMd,
                    border: Border.all(
                      color: AppColors.warning.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.call_split_rounded,
                            size: 24,
                            color: AppColors.onWarningContainer,
                          ),
                          const SizedBox(width: AppSpacing.gutterSm),
                          Expanded(
                            child: Text(
                              'Ditemukan Konflik Aturan',
                              style: AppTypography.headlineMd(
                                color: AppColors.onWarningContainer,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.gutterSm),
                      Text(
                        'Lebih dari satu aturan Forward Chaining terpenuhi secara bersamaan dan menghasilkan kandidat Irban yang berbeda.',
                        style: AppTypography.bodyMd(
                          color: AppColors.onWarningContainer,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.section),

                // Conflicting Rules Comparison
                Text(
                  'Kandidat Hasil Inferensi',
                  style: AppTypography.titleMd(color: p.onSurface),
                ),
                const SizedBox(height: AppSpacing.gutterMd),

                ...candidates.map((cand) {
                  return Padding(
                    padding:
                        const EdgeInsets.only(bottom: AppSpacing.gutterMd),
                    child: SarongCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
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
                                  cand.ruleLabel,
                                  style: AppTypography.monoSm(
                                    color: p.primary,
                                    tabular: false,
                                  ),
                                ),
                              ),
                              Icon(
                                Icons.arrow_forward_rounded,
                                size: 18,
                                color: p.outline,
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.gutterSm),
                          Text(
                            cand.candidateTitle,
                            style: AppTypography.titleMd(color: p.onSurface),
                          ),
                          const SizedBox(height: AppSpacing.gutterSm),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(AppSpacing.gutterSm),
                            decoration: BoxDecoration(
                              color: p.surfaceContainerLow,
                              borderRadius: AppSpacing.brSm,
                            ),
                            child: Text(
                              cand.ruleExpression,
                              style: AppTypography.monoSm(
                                color: p.onSurfaceVariant,
                                tabular: false,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),

                const SizedBox(height: AppSpacing.gutterSm),

                // Status Card
                SarongCard(
                  backgroundColor: p.surfaceContainerLow,
                  padding: const EdgeInsets.all(AppSpacing.gutterMd),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Status Penugasan',
                        style:
                            AppTypography.labelMd(color: p.onSurfaceVariant),
                      ),
                      const SizedBox(height: AppSpacing.gutterSm),
                      const SarongStatusBadge(
                        label: 'Membutuhkan Verifikasi Petugas',
                        variant: SarongBadgeVariant.waiting,
                        compact: true,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.section),

                // Actions
                SarongButton(
                  label: 'Verifikasi Penugasan',
                  onPressed: () => Navigator.of(context).pushNamed(
                    AppRoutes.adminVerifikasi,
                    arguments: ticket.ticketNumber,
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterSm),
                SarongButton(
                  label: 'Lihat Detail Aturan',
                  variant: SarongButtonVariant.outline,
                  onPressed: () => Navigator.of(context).pushNamed(
                    AppRoutes.rekomendasiIrban,
                    arguments: ticket.ticketNumber,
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
