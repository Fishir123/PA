import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/app_routes.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';
import '../core/widgets/sarong_widgets.dart';
import '../data/app_state.dart';

class KonsultasiBerhasilScreen extends StatefulWidget {
  final String? ticketNumber;

  const KonsultasiBerhasilScreen({super.key, this.ticketNumber});

  @override
  State<KonsultasiBerhasilScreen> createState() =>
      _KonsultasiBerhasilScreenState();
}

class _KonsultasiBerhasilScreenState extends State<KonsultasiBerhasilScreen> {
  bool _copied = false;
  Timer? _resetTimer;

  @override
  void dispose() {
    _resetTimer?.cancel();
    super.dispose();
  }

  void _copyTicket(String number) {
    Clipboard.setData(ClipboardData(text: number));
    setState(() => _copied = true);
    _resetTimer?.cancel();
    _resetTimer = Timer(const Duration(milliseconds: 1800), () {
      if (mounted) setState(() => _copied = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = SarongPalette.of(context);
    final ticket = SarongScope.of(context).ticketByNumber(widget.ticketNumber);

    return Scaffold(
      backgroundColor: p.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.pageMargin,
            vertical: AppSpacing.gutterXl,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(height: AppSpacing.gutterSm),
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Success Icon
                        Container(
                          width: 80,
                          height: 80,
                          decoration: const BoxDecoration(
                            color: AppColors.successContainer,
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.check_circle_rounded,
                            size: 44,
                            color: AppColors.success,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.gutterMd),
                        Text(
                          'Konsultasi Berhasil Dikirim',
                          textAlign: TextAlign.center,
                          style: AppTypography.headlineLg(color: p.onSurface),
                        ),
                        const SizedBox(height: 6),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 320),
                          child: Text(
                            'Permohonan konsultasi Anda telah tercatat di sistem Inspektorat Daerah Kabupaten Pamekasan.',
                            textAlign: TextAlign.center,
                            style: AppTypography.bodyMd(
                              color: p.onSurfaceVariant,
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.section),

                        // Ticket Summary Card
                        SarongCard(
                          padding: const EdgeInsets.all(AppSpacing.gutterXl),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.only(
                                  bottom: AppSpacing.gutterMd,
                                ),
                                decoration: BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(color: p.outlineVariant),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Nomor Tiket',
                                            style: AppTypography.labelSm(
                                              color: p.onSurfaceVariant,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            ticket.ticketNumber,
                                            style: AppTypography.monoHeadline(
                                              color: p.primary,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Material(
                                      color: p.surfaceContainerLow,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: AppSpacing.brDefault,
                                        side: BorderSide(
                                          color: p.outlineVariant,
                                        ),
                                      ),
                                      child: InkWell(
                                        borderRadius: AppSpacing.brDefault,
                                        onTap: () =>
                                            _copyTicket(ticket.ticketNumber),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: AppSpacing.gutterMd,
                                            vertical: AppSpacing.gutterSm,
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Icon(
                                                _copied
                                                    ? Icons.check_rounded
                                                    : Icons.content_copy_rounded,
                                                size: 16,
                                                color: p.primary,
                                              ),
                                              const SizedBox(width: 6),
                                              Text(
                                                _copied ? 'Tersalin' : 'Salin',
                                                style: AppTypography.labelMd(
                                                  color: p.primary,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: AppSpacing.gutterLg),
                              Text(
                                'Tanggal',
                                style: AppTypography.labelSm(
                                  color: p.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                ticket.date,
                                style: AppTypography.bodyMd(
                                  color: p.onSurface,
                                  weight: 500,
                                  tabular: true,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.gutterMd),
                              Text(
                                'Status',
                                style: AppTypography.labelSm(
                                  color: p.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(height: 6),
                              SarongStatusBadge(
                                label: ticket.statusLabel,
                                variant: ticket.statusVariant,
                                compact: true,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Actions
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.gutterLg),
                child: Column(
                  children: [
                    SarongButton(
                      label: 'Lihat Tiket',
                      onPressed: () =>
                          Navigator.of(context).pushReplacementNamed(
                        AppRoutes.detailTiket,
                        arguments: ticket.ticketNumber,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.gutterMd),
                    SarongButton(
                      label: 'Kembali ke Beranda',
                      variant: SarongButtonVariant.secondary,
                      onPressed: () =>
                          Navigator.of(context).pushNamedAndRemoveUntil(
                        AppRoutes.home,
                        (_) => false,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
