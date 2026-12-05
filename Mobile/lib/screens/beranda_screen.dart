import 'package:flutter/material.dart';
import '../core/app_routes.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';
import '../core/widgets/sarong_widgets.dart';
import '../data/app_state.dart';

class BerandaBody extends StatelessWidget {
  final VoidCallback onOpenRiwayat;
  final VoidCallback onOpenProfil;

  const BerandaBody({
    super.key,
    required this.onOpenRiwayat,
    required this.onOpenProfil,
  });

  void _showPanduanSheet(BuildContext context) {
    final p = SarongPalette.of(context);
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: p.surfaceContainerLowest,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(AppSpacing.gutterXl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Panduan Pengajuan Konsultasi',
              style: AppTypography.headlineMd(color: p.onSurface),
            ),
            const SizedBox(height: AppSpacing.gutterMd),
            _GuideStepRow(
              number: '1',
              title: 'Pilih Kategori Konsultasi',
              subtitle:
                  'Sistem memetakan kewenangan Irban menggunakan metode Forward Chaining.',
            ),
            const SizedBox(height: AppSpacing.gutterMd),
            _GuideStepRow(
              number: '2',
              title: 'Lengkapi Detail & Lampiran',
              subtitle:
                  'Isi judul, deskripsi permasalahan, kronologi, dan unggah dokumen pendukung.',
            ),
            const SizedBox(height: AppSpacing.gutterMd),
            _GuideStepRow(
              number: '3',
              title: 'Pantau Tiket, SLA & Tindak Lanjut',
              subtitle:
                  'Nomor tiket diterbitkan otomatis dan diverifikasi oleh petugas Inspektorat.',
            ),
            const SizedBox(height: AppSpacing.gutterXl),
            SarongButton(
              label: 'Mulai Ajukan Konsultasi',
              leadingIcon: Icons.add_rounded,
              onPressed: () {
                Navigator.of(ctx).pop();
                Navigator.of(context).pushNamed(AppRoutes.ajukanKonsultasi);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = SarongPalette.of(context);
    final state = SarongScope.of(context);
    final activeTicket = state.primaryTicket;
    final stepLabels = const [
      'Pengajuan',
      'Verifikasi',
      'Penugasan',
      'Proses',
      'Selesai',
    ];

    return Column(
      children: [
        // Sticky Header
        Container(
          decoration: BoxDecoration(
            color: p.surfaceContainerLowest,
            border: Border(bottom: BorderSide(color: p.outlineVariant)),
          ),
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.pageMargin,
                AppSpacing.gutterLg,
                AppSpacing.pageMargin,
                AppSpacing.gutterMd,
              ),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: p.primary,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Icon(
                      Icons.assured_workload_rounded,
                      size: 20,
                      color: p.onPrimary,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.gutterMd),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Selamat datang 👋',
                          style: AppTypography.bodySm(
                            color: p.onSurfaceVariant,
                          ),
                        ),
                        Text(
                          state.user.fullName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.titleMd(color: p.onSurface),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.gutterSm),
                  SarongIconButton(
                    icon: Icons.notifications_none_rounded,
                    tooltip: 'Notifikasi',
                    showUnreadDot: state.unreadNotificationCount > 0,
                    onTap: () =>
                        Navigator.of(context).pushNamed(AppRoutes.notifikasi),
                  ),
                  const SizedBox(width: AppSpacing.gutterSm),
                  SarongIconButton(
                    icon: Icons.person_outline_rounded,
                    tooltip: 'Profil Pengguna',
                    backgroundColor: p.secondaryContainer,
                    iconColor: p.onSecondaryContainer,
                    onTap: onOpenProfil,
                  ),
                ],
              ),
            ),
          ),
        ),

        // Main Scrollable Content
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.pageMargin,
              AppSpacing.gutterLg,
              AppSpacing.pageMargin,
              AppSpacing.gutterXl,
            ),
            children: [
              // Hero Card
              Container(
                padding: const EdgeInsets.all(AppSpacing.gutterXl),
                decoration: BoxDecoration(
                  color: AppColors.lightPrimary,
                  borderRadius: AppSpacing.brLg,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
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
                          color: AppColors.lightOutlineVariant
                              .withValues(alpha: 0.3),
                        ),
                      ),
                      child: Text(
                        'Inspektorat Daerah Kab. Pamekasan',
                        style: AppTypography.labelSm(
                          color: AppColors.lightOnPrimaryContainer,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.gutterMd),
                    Text(
                      'Butuh Konsultasi?',
                      style: AppTypography.headlineMd(
                        color: AppColors.lightOnPrimary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Ajukan konsultasi kepada Inspektorat dengan mudah melalui SARONG ANKER.',
                      style: AppTypography.bodyMd(
                        color: AppColors.lightOnPrimary.withValues(alpha: 0.9),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.gutterLg),
                    SarongButton(
                      label: 'Ajukan Konsultasi',
                      leadingIcon: Icons.add_rounded,
                      variant: SarongButtonVariant.surfaceOnPrimary,
                      onPressed: () => Navigator.of(context)
                          .pushNamed(AppRoutes.ajukanKonsultasi),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.section),

              // Quick Actions: Layanan Cepat
              Text(
                'Layanan Cepat',
                style: AppTypography.titleMd(color: p.onSurface),
              ),
              const SizedBox(height: AppSpacing.gutterMd),
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: _QuickActionTile(
                        icon: Icons.edit_document,
                        label: 'Ajukan\nKonsultasi',
                        onTap: () => Navigator.of(context)
                            .pushNamed(AppRoutes.ajukanKonsultasi),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.gutterSm),
                    Expanded(
                      child: _QuickActionTile(
                        icon: Icons.confirmation_number_outlined,
                        label: 'Cek\nTiket',
                        onTap: () => Navigator.of(context).pushNamed(
                          AppRoutes.detailTiket,
                          arguments: activeTicket.ticketNumber,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.gutterSm),
                    Expanded(
                      child: _QuickActionTile(
                        icon: Icons.history_rounded,
                        label: 'Riwayat',
                        onTap: onOpenRiwayat,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.gutterSm),
                    Expanded(
                      child: _QuickActionTile(
                        icon: Icons.call_outlined,
                        label: 'Kontak',
                        onTap: () => Navigator.of(context)
                            .pushNamed(AppRoutes.kontakResmi),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.section),

              // Konsultasi Saya
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'Konsultasi Saya',
                      style: AppTypography.titleMd(color: p.onSurface),
                    ),
                  ),
                  InkWell(
                    onTap: onOpenRiwayat,
                    borderRadius: AppSpacing.brSm,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 2,
                      ),
                      child: Text(
                        'Lihat Semua',
                        style: AppTypography.labelMd(color: p.primary),
                      ),
                    ),
                  ),
                ],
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
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                activeTicket.ticketNumber,
                                style: AppTypography.monoMd(color: p.primary),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                activeTicket.category,
                                style:
                                    AppTypography.titleMd(color: p.onSurface),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: AppSpacing.gutterSm),
                        SarongStatusBadge(
                          label: activeTicket.statusLabel,
                          variant: activeTicket.statusVariant,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.gutterMd),

                    // 5-Step Progress Bar
                    Row(
                      children: List.generate(5, (i) {
                        final filled = i < activeTicket.progressStep5;
                        return Expanded(
                          child: Container(
                            margin: EdgeInsets.only(right: i < 4 ? 4 : 0),
                            height: 6,
                            decoration: BoxDecoration(
                              color:
                                  filled ? p.primary : p.surfaceContainerHigh,
                              borderRadius: AppSpacing.brFull,
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: List.generate(5, (i) {
                        final filled = i < activeTicket.progressStep5;
                        return Expanded(
                          child: Text(
                            stepLabels[i],
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.labelSm(
                              color: filled ? p.primary : p.onSurfaceVariant,
                            ).copyWith(fontSize: 10.5),
                          ),
                        );
                      }),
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
                              activeTicket.date,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.bodySm(
                                color: p.onSurfaceVariant,
                                tabular: true,
                              ),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.gutterSm),
                          SarongButton(
                            label: 'Lihat Detail',
                            fullWidth: false,
                            compact: true,
                            onPressed: () => Navigator.of(context).pushNamed(
                              AppRoutes.detailTiket,
                              arguments: activeTicket.ticketNumber,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.section),

              // Informasi Layanan
              Text(
                'Informasi Layanan',
                style: AppTypography.titleMd(color: p.onSurface),
              ),
              const SizedBox(height: AppSpacing.gutterMd),
              SarongCard(
                onTap: () => _showPanduanSheet(context),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.infoContainer,
                        borderRadius: AppSpacing.brMd,
                      ),
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.menu_book_rounded,
                        size: 20,
                        color: AppColors.onInfoContainer,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.gutterMd),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Bagaimana cara mengajukan konsultasi?',
                            style: AppTypography.titleMd(color: p.onSurface),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Panduan penggunaan SARONG ANKER',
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
                      color: p.onSurfaceVariant,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.gutterSm),
              SarongCard(
                onTap: () =>
                    Navigator.of(context).pushNamed(AppRoutes.profilTim),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: p.secondaryContainer,
                        borderRadius: AppSpacing.brMd,
                      ),
                      alignment: Alignment.center,
                      child: Icon(
                        Icons.groups_2_outlined,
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
                            'Profil Tim Inspektorat',
                            style: AppTypography.titleMd(color: p.onSurface),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Profil Irban & bidang kewenangan pengawasan',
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
                      color: p.onSurfaceVariant,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickActionTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final p = SarongPalette.of(context);
    return SarongCard(
      padding: const EdgeInsets.symmetric(
        horizontal: 6,
        vertical: AppSpacing.gutterSm + 2,
      ),
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: p.secondaryContainer,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Icon(icon, size: 18, color: p.primary),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: AppTypography.labelSm(color: p.onSurface),
          ),
        ],
      ),
    );
  }
}

class _GuideStepRow extends StatelessWidget {
  final String number;
  final String title;
  final String subtitle;

  const _GuideStepRow({
    required this.number,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final p = SarongPalette.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 26,
          height: 26,
          decoration: BoxDecoration(
            color: p.primary,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Text(
            number,
            style: AppTypography.labelMd(color: p.onPrimary),
          ),
        ),
        const SizedBox(width: AppSpacing.gutterMd),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppTypography.titleMd(color: p.onSurface)),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: AppTypography.bodySm(color: p.onSurfaceVariant),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
