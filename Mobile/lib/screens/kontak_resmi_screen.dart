import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';
import '../core/widgets/sarong_widgets.dart';

class KontakResmiScreen extends StatelessWidget {
  const KontakResmiScreen({super.key});

  void _copyAndNotify(BuildContext context, String value, String message) {
    Clipboard.setData(ClipboardData(text: value));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = SarongPalette.of(context);

    return Scaffold(
      body: Column(
        children: [
          SarongHeader(
            title: 'Kontak Resmi',
            subtitle: 'Inspektorat Daerah Kab. Pamekasan',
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
                // Office Information Card
                SarongCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _OfficeInfoRow(
                        icon: Icons.location_on_outlined,
                        label: 'Alamat Kantor',
                        value:
                            'Jl. Kabupaten No. 107, Bugih, Kec. Pamekasan, Kabupaten Pamekasan, Jawa Timur 69316',
                        valueStyle: AppTypography.bodyMd(color: p.onSurface),
                        showTopBorder: false,
                      ),
                      _OfficeInfoRow(
                        icon: Icons.call_outlined,
                        label: 'Nomor Telepon',
                        value: '(0324) 322456',
                        valueStyle: AppTypography.monoMd(color: p.onSurface),
                      ),
                      _OfficeInfoRow(
                        icon: Icons.mail_outline_rounded,
                        label: 'Email Resmi',
                        value: 'inspektorat@pamekasankab.go.id',
                        valueStyle: AppTypography.bodyMd(color: p.onSurface),
                      ),
                      _OfficeInfoRow(
                        icon: Icons.language_rounded,
                        label: 'Website',
                        value: 'inspektorat.pamekasankab.go.id',
                        valueStyle: AppTypography.bodyMd(color: p.primary),
                      ),
                      _OfficeInfoRow(
                        icon: Icons.schedule_rounded,
                        label: 'Jam Layanan',
                        value: 'Senin – Kamis: 08.00 – 15.30 WIB',
                        secondaryValue: 'Jumat: 08.00 – 14.30 WIB',
                        valueStyle: AppTypography.bodyMd(color: p.onSurface),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.section),

                // Lokasi Kantor Map Preview Card
                Text(
                  'Lokasi Kantor',
                  style: AppTypography.titleMd(color: p.onSurface),
                ),
                const SizedBox(height: AppSpacing.gutterSm),
                SarongCard(
                  backgroundColor: p.secondaryContainer.withValues(alpha: 0.4),
                  padding: const EdgeInsets.all(AppSpacing.gutterXl),
                  onTap: () => _copyAndNotify(
                    context,
                    '-7.1568, 113.4746',
                    'Koordinat lokasi Inspektorat Pamekasan disalin.',
                  ),
                  child: Column(
                    children: [
                      Icon(Icons.map_outlined, size: 36, color: p.primary),
                      const SizedBox(height: AppSpacing.gutterSm),
                      Text(
                        'Kantor Inspektorat Daerah Pamekasan',
                        textAlign: TextAlign.center,
                        style: AppTypography.titleMd(color: p.onSurface),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '-7.1568° S, 113.4746° E',
                        style: AppTypography.monoSm(
                          color: p.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.section),

                // Action Buttons
                SarongButton(
                  label: 'Hubungi',
                  leadingIcon: Icons.call_outlined,
                  onPressed: () => _copyAndNotify(
                    context,
                    '0324322456',
                    'Nomor telepon (0324) 322456 disalin ke papan klip.',
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterSm),
                Row(
                  children: [
                    Expanded(
                      child: SarongButton(
                        label: 'Email',
                        leadingIcon: Icons.mail_outline_rounded,
                        variant: SarongButtonVariant.secondary,
                        onPressed: () => _copyAndNotify(
                          context,
                          'inspektorat@pamekasankab.go.id',
                          'Alamat email resmi disalin ke papan klip.',
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.gutterSm),
                    Expanded(
                      child: SarongButton(
                        label: 'Buka Maps',
                        leadingIcon: Icons.directions_outlined,
                        variant: SarongButtonVariant.outline,
                        onPressed: () => _copyAndNotify(
                          context,
                          'Jl. Kabupaten No. 107, Pamekasan, Jawa Timur',
                          'Alamat kantor disalin untuk navigasi Maps.',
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
    );
  }
}

class _OfficeInfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String? secondaryValue;
  final TextStyle valueStyle;
  final bool showTopBorder;

  const _OfficeInfoRow({
    required this.icon,
    required this.label,
    required this.value,
    this.secondaryValue,
    required this.valueStyle,
    this.showTopBorder = true,
  });

  @override
  Widget build(BuildContext context) {
    final p = SarongPalette.of(context);
    return Container(
      margin: EdgeInsets.only(top: showTopBorder ? AppSpacing.gutterLg : 0),
      padding: EdgeInsets.only(top: showTopBorder ? AppSpacing.gutterMd : 0),
      decoration: showTopBorder
          ? BoxDecoration(
              border: Border(top: BorderSide(color: p.outlineVariant)),
            )
          : null,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(icon, size: 22, color: p.primary),
          ),
          const SizedBox(width: AppSpacing.gutterMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTypography.labelSm(color: p.onSurfaceVariant),
                ),
                const SizedBox(height: 2),
                Text(value, style: valueStyle),
                if (secondaryValue != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    secondaryValue!,
                    style: AppTypography.bodySm(color: p.onSurfaceVariant),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
