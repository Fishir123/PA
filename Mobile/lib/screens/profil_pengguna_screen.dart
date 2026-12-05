import 'package:flutter/material.dart';
import '../core/app_routes.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';
import '../core/widgets/sarong_widgets.dart';
import '../data/app_state.dart';

class ProfilPenggunaScreen extends StatelessWidget {
  const ProfilPenggunaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ProfilPenggunaBody(
        showBackButton: true,
        onOpenRiwayat: () =>
            Navigator.of(context).pushNamed(AppRoutes.riwayat),
      ),
    );
  }
}

class ProfilPenggunaBody extends StatelessWidget {
  final VoidCallback onOpenRiwayat;
  final bool showBackButton;

  const ProfilPenggunaBody({
    super.key,
    required this.onOpenRiwayat,
    this.showBackButton = false,
  });

  void _showEditProfileSheet(BuildContext context) {
    final state = SarongScope.of(context);
    final p = SarongPalette.of(context);
    final nameCtrl = TextEditingController(text: state.user.fullName);
    final emailCtrl = TextEditingController(text: state.user.email);
    final phoneCtrl = TextEditingController(text: state.user.phone);
    final unitCtrl = TextEditingController(text: state.user.unit);

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: p.surfaceContainerLowest,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          left: AppSpacing.gutterXl,
          right: AppSpacing.gutterXl,
          top: AppSpacing.gutterXl,
          bottom: MediaQuery.of(ctx).viewInsets.bottom + AppSpacing.gutterXl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Edit Profil Pengguna',
              style: AppTypography.headlineMd(color: p.onSurface),
            ),
            const SizedBox(height: AppSpacing.gutterLg),
            SarongLabeledField(
              label: 'Nama Lengkap',
              child: TextField(controller: nameCtrl),
            ),
            const SizedBox(height: AppSpacing.gutterMd),
            SarongLabeledField(
              label: 'Email Dinas',
              child: TextField(controller: emailCtrl),
            ),
            const SizedBox(height: AppSpacing.gutterMd),
            SarongLabeledField(
              label: 'Nomor Telepon',
              child: TextField(controller: phoneCtrl),
            ),
            const SizedBox(height: AppSpacing.gutterMd),
            SarongLabeledField(
              label: 'Perangkat Daerah / Unit Kerja',
              child: TextField(controller: unitCtrl),
            ),
            const SizedBox(height: AppSpacing.gutterXl),
            SarongButton(
              label: 'Simpan Perubahan',
              onPressed: () {
                state.updateProfile(
                  fullName: nameCtrl.text,
                  email: emailCtrl.text,
                  phone: phoneCtrl.text,
                  unit: unitCtrl.text,
                );
                Navigator.of(ctx).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Profil pengguna berhasil diperbarui.'),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showInfoDialog(
    BuildContext context, {
    required String title,
    required String body,
  }) {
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
            Text(title, style: AppTypography.headlineMd(color: p.onSurface)),
            const SizedBox(height: AppSpacing.gutterMd),
            Text(
              body,
              style: AppTypography.bodyMd(color: p.onSurfaceVariant),
            ),
            const SizedBox(height: AppSpacing.gutterXl),
            SarongButton(
              label: 'Tutup',
              variant: SarongButtonVariant.secondary,
              onPressed: () => Navigator.of(ctx).pop(),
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
    final user = state.user;
    final isDark = state.themeMode == ThemeMode.dark;

    return Column(
      children: [
        // Sticky Header
        Container(
          width: double.infinity,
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
                  if (showBackButton) ...[
                    SarongIconButton(
                      icon: Icons.arrow_back_rounded,
                      onTap: () => Navigator.of(context).maybePop(),
                    ),
                    const SizedBox(width: AppSpacing.gutterMd),
                  ],
                  Text(
                    'Profil',
                    style: AppTypography.headlineMd(color: p.onSurface),
                  ),
                ],
              ),
            ),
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
              // User Identity Card
              SarongCard(
                child: Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: p.primary,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        user.initials,
                        style: AppTypography.headlineMd(color: p.onPrimary),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.gutterMd),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user.fullName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.titleLg(color: p.onSurface),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            user.email,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.bodySm(
                              color: p.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            user.phone,
                            style: AppTypography.monoSm(
                              color: p.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.section),

              // Menu List
              SarongCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    _ProfileMenuTile(
                      icon: Icons.manage_accounts_outlined,
                      label: 'Edit Profil',
                      onTap: () => _showEditProfileSheet(context),
                    ),
                    const Divider(height: 1),
                    _ProfileMenuTile(
                      icon: Icons.history_rounded,
                      label: 'Riwayat Konsultasi',
                      onTap: onOpenRiwayat,
                    ),
                    const Divider(height: 1),
                    _ProfileMenuTile(
                      icon: Icons.notifications_none_rounded,
                      label: 'Notifikasi',
                      onTap: () =>
                          Navigator.of(context).pushNamed(AppRoutes.notifikasi),
                    ),
                    const Divider(height: 1),
                    _ProfileMenuTile(
                      icon: Icons.groups_2_outlined,
                      label: 'Tim Inspektorat',
                      onTap: () =>
                          Navigator.of(context).pushNamed(AppRoutes.profilTim),
                    ),
                    const Divider(height: 1),
                    _ProfileMenuTile(
                      icon: Icons.verified_user_outlined,
                      label: 'Panel Petugas / Admin',
                      onTap: () => Navigator.of(context).pushNamed(
                        AppRoutes.adminVerifikasi,
                        arguments: state.primaryTicket.ticketNumber,
                      ),
                    ),
                    const Divider(height: 1),
                    _ProfileMenuTile(
                      icon: Icons.help_outline_rounded,
                      label: 'Bantuan & Kontak Resmi',
                      onTap: () => Navigator.of(context)
                          .pushNamed(AppRoutes.kontakResmi),
                    ),
                    const Divider(height: 1),
                    _ProfileMenuTile(
                      icon: isDark
                          ? Icons.light_mode_outlined
                          : Icons.dark_mode_outlined,
                      label: isDark
                          ? 'Mode Tampilan: Gelap'
                          : 'Mode Tampilan: Terang',
                      onTap: state.toggleThemeMode,
                    ),
                    const Divider(height: 1),
                    _ProfileMenuTile(
                      icon: Icons.info_outline_rounded,
                      label: 'Tentang SARONG ANKER',
                      onTap: () => _showInfoDialog(
                        context,
                        title: 'Tentang SARONG ANKER',
                        body:
                            'SARONG ANKER (Sarana Konsultasi Online) adalah platform konsultasi resmi Inspektorat Daerah Kabupaten Pamekasan dengan dukungan rekomendasi penugasan Inspektur Pembantu (Irban) berbasis metode Forward Chaining.',
                      ),
                    ),
                    const Divider(height: 1),
                    _ProfileMenuTile(
                      icon: Icons.policy_outlined,
                      label: 'Kebijakan Privasi',
                      onTap: () => _showInfoDialog(
                        context,
                        title: 'Kebijakan Privasi',
                        body:
                            'Seluruh data konsultasi, kronologi, dan dokumen lampiran dikelola secara rahasia sesuai tata kelola keamanan informasi Pemerintah Kabupaten Pamekasan dan hanya diakses oleh petugas berwenang.',
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.section),

              // Logout Button
              SarongButton(
                label: 'Logout',
                leadingIcon: Icons.logout_rounded,
                variant: SarongButtonVariant.dangerSoft,
                onPressed: () => Navigator.of(context)
                    .pushNamedAndRemoveUntil(AppRoutes.login, (_) => false),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ProfileMenuTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ProfileMenuTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final p = SarongPalette.of(context);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.gutterLg,
          vertical: AppSpacing.gutterMd + 2,
        ),
        child: Row(
          children: [
            Icon(icon, size: 20, color: p.primary),
            const SizedBox(width: AppSpacing.gutterMd),
            Expanded(
              child: Text(
                label,
                style: AppTypography.bodyMd(color: p.onSurface),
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
    );
  }
}
