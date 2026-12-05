import 'package:flutter/material.dart';
import '../core/app_routes.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';
import '../core/widgets/sarong_widgets.dart';
import '../data/app_state.dart';

class FallbackAturanScreen extends StatelessWidget {
  final String? ticketNumber;

  const FallbackAturanScreen({super.key, this.ticketNumber});

  @override
  Widget build(BuildContext context) {
    final p = SarongPalette.of(context);
    final ticket = SarongScope.of(context)
        .ticketByNumber(ticketNumber ?? 'TKT-2026-00127');

    return Scaffold(
      body: Column(
        children: [
          SarongHeader(
            title: 'Rekomendasi Penugasan',
            subtitle: '${ticket.ticketNumber} • Fallback',
            monoSubtitle: true,
            onBack: () => Navigator.of(context).maybePop(),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.pageMargin,
                vertical: AppSpacing.gutterXl,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Center(
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                color: p.surfaceContainer,
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: Icon(
                                Icons.search_off_rounded,
                                size: 40,
                                color: p.primary,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.section),
                            ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 290),
                              child: Column(
                                children: [
                                  Text(
                                    'Rekomendasi Belum Tersedia',
                                    textAlign: TextAlign.center,
                                    style: AppTypography.headlineMd(
                                      color: p.onSurface,
                                    ),
                                  ),
                                  const SizedBox(height: AppSpacing.gutterSm),
                                  Text(
                                    'Belum ditemukan aturan yang sesuai dengan kategori konsultasi ini.',
                                    textAlign: TextAlign.center,
                                    style: AppTypography.bodyMd(
                                      color: p.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: AppSpacing.section),

                            // Status Pill Card
                            SarongCard(
                              child: Column(
                                children: [
                                  Text(
                                    'Status Saat Ini',
                                    style: AppTypography.labelSm(
                                      color: p.onSurfaceVariant,
                                    ),
                                  ),
                                  const SizedBox(height: AppSpacing.gutterSm),
                                  const SarongStatusBadge(
                                    label: 'Menunggu Verifikasi Petugas',
                                    variant: SarongBadgeVariant.waiting,
                                  ),
                                  const SizedBox(height: AppSpacing.gutterSm),
                                  Text(
                                    'Petugas Inspektorat akan meninjau deskripsi kasus secara manual dan menentukan penugasan Irban yang berwenang.',
                                    textAlign: TextAlign.center,
                                    style: AppTypography.bodySm(
                                      color: p.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SarongButton(
                    label: 'Kembali ke Detail Tiket',
                    onPressed: () {
                      Navigator.of(context).pushReplacementNamed(
                        AppRoutes.detailTiket,
                        arguments: ticket.ticketNumber,
                      );
                    },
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
