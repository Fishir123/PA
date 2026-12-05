import 'package:flutter/material.dart';
import '../core/app_routes.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';
import '../core/widgets/sarong_widgets.dart';
import '../data/app_state.dart';

class AdminVerifikasiScreen extends StatefulWidget {
  final String? ticketNumber;

  const AdminVerifikasiScreen({super.key, this.ticketNumber});

  @override
  State<AdminVerifikasiScreen> createState() => _AdminVerifikasiScreenState();
}

class _AdminVerifikasiScreenState extends State<AdminVerifikasiScreen> {
  static const _irbanOptions = [
    'Irban Bidang Keuangan',
    'Irban Bidang Pemerintahan',
    'Irban Bidang Kesejahteraan Rakyat',
    'Irban Bidang Investigasi',
  ];

  String _selectedIrban = _irbanOptions.first;
  bool _showOverrideBox = true;
  final _reasonCtrl = TextEditingController();
  String? _currentTicketNumber;

  @override
  void initState() {
    super.initState();
    _currentTicketNumber = widget.ticketNumber;
  }

  @override
  void dispose() {
    _reasonCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = SarongPalette.of(context);
    final state = SarongScope.of(context);
    final ticket = state.ticketByNumber(_currentTicketNumber);

    final suggestedIrban = _irbanOptions.contains(ticket.recommendedIrban)
        ? ticket.recommendedIrban
        : 'Irban Bidang Keuangan';

    return Scaffold(
      body: Column(
        children: [
          SarongHeader(
            title: ticket.ticketNumber,
            subtitle: 'Panel Petugas / Admin',
            monoTitle: true,
            navyAdminStyle: true,
            onBack: () => Navigator.of(context).maybePop(),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.successContainer,
                    borderRadius: AppSpacing.brFull,
                  ),
                  child: Text(
                    'SLA: 18 Jam',
                    style: AppTypography.labelSm(
                      color: AppColors.onSuccessContainer,
                    ),
                  ),
                ),
                PopupMenuButton<String>(
                  tooltip: 'Pilih Tiket Antrean',
                  icon: const Icon(
                    Icons.swap_horiz_rounded,
                    color: AppColors.lightOnPrimary,
                    size: 20,
                  ),
                  onSelected: (selectedNum) {
                    setState(() => _currentTicketNumber = selectedNum);
                  },
                  itemBuilder: (_) => state.tickets
                      .map(
                        (t) => PopupMenuItem(
                          value: t.ticketNumber,
                          child: Text('${t.ticketNumber} • ${t.category}'),
                        ),
                      )
                      .toList(),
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
                // Data Pemohon & Detail Konsultasi
                SarongCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.only(
                          bottom: AppSpacing.gutterSm,
                        ),
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(color: p.outlineVariant),
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Pemohon',
                                    style: AppTypography.labelSm(
                                      color: p.onSurfaceVariant,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    ticket.applicantName,
                                    style: AppTypography.titleMd(
                                      color: p.onSurface,
                                    ),
                                  ),
                                  Text(
                                    ticket.applicantUnit,
                                    style: AppTypography.bodySm(
                                      color: p.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: AppSpacing.gutterSm),
                            SarongStatusBadge(
                              label: ticket.recommendationVerificationStatus ==
                                      'Terverifikasi Petugas'
                                  ? 'Terverifikasi'
                                  : 'Menunggu Verifikasi',
                              variant:
                                  ticket.recommendationVerificationStatus ==
                                          'Terverifikasi Petugas'
                                      ? SarongBadgeVariant.success
                                      : SarongBadgeVariant.waiting,
                              showDot: false,
                              compact: true,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.gutterMd),
                      Text(
                        'Kategori & Judul',
                        style:
                            AppTypography.labelSm(color: p.onSurfaceVariant),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        ticket.category,
                        style: AppTypography.titleMd(color: p.primary),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${ticket.title} — ${ticket.description}',
                        style: AppTypography.bodyMd(color: p.onSurface),
                      ),
                      if (ticket.attachmentName != null) ...[
                        const SizedBox(height: AppSpacing.gutterMd),
                        Container(
                          padding: const EdgeInsets.all(AppSpacing.gutterSm),
                          decoration: BoxDecoration(
                            color: p.surfaceContainerLow,
                            borderRadius: AppSpacing.brDefault,
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.picture_as_pdf_outlined,
                                size: 18,
                                color: p.primary,
                              ),
                              const SizedBox(width: AppSpacing.gutterSm),
                              Expanded(
                                child: Text(
                                  ticket.attachmentName!,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style:
                                      AppTypography.labelMd(color: p.onSurface),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.section),

                // Fakta & Rekomendasi Forward Chaining
                SarongCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              'Rekomendasi Forward Chaining',
                              style: AppTypography.titleMd(color: p.onSurface),
                            ),
                          ),
                          InkWell(
                            borderRadius: AppSpacing.brSm,
                            onTap: () => Navigator.of(context).pushNamed(
                              AppRoutes.rekomendasiIrban,
                              arguments: ticket.ticketNumber,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 2,
                              ),
                              child: Text(
                                'Jejak Lengkap',
                                style: AppTypography.labelMd(color: p.primary),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.gutterMd),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(AppSpacing.gutterMd),
                        decoration: BoxDecoration(
                          color: p.secondaryContainer.withValues(alpha: 0.6),
                          borderRadius: AppSpacing.brMd,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Kandidat Irban Disarankan Sistem',
                              style: AppTypography.labelSm(color: p.primary),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              ticket.recommendedIrban,
                              style: AppTypography.titleLg(color: p.onSurface),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Fakta: ${ticket.initialFact} → Aturan 1 → Aturan 2',
                              style: AppTypography.monoSm(
                                color: p.onSurfaceVariant,
                                tabular: false,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.gutterMd),
                      Container(
                        padding: const EdgeInsets.all(AppSpacing.gutterSm),
                        decoration: BoxDecoration(
                          color: AppColors.warningContainer,
                          borderRadius: AppSpacing.brMd,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Padding(
                              padding: EdgeInsets.only(top: 1),
                              child: Icon(
                                Icons.warning_amber_rounded,
                                size: 18,
                                color: AppColors.onWarningContainer,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.gutterSm),
                            Expanded(
                              child: Text(
                                'Keputusan penugasan tetap berada pada petugas berwenang.',
                                style: AppTypography.bodySm(
                                  color: AppColors.onWarningContainer,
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

                // Keputusan Penugasan Petugas
                SarongCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Keputusan Penugasan Petugas',
                        style: AppTypography.titleMd(color: p.onSurface),
                      ),
                      const SizedBox(height: AppSpacing.gutterMd),
                      SarongButton(
                        label: 'Terima Rekomendasi & Verifikasi',
                        leadingIcon: Icons.verified_outlined,
                        onPressed: () {
                          setState(() => _showOverrideBox = false);
                          state.verifyTicketAssignment(
                            ticketNumber: ticket.ticketNumber,
                            assignedIrban: suggestedIrban,
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Tiket ${ticket.ticketNumber} diverifikasi ke $suggestedIrban.',
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: AppSpacing.gutterSm),
                      SarongButton(
                        label: 'Ubah Penugasan',
                        leadingIcon: Icons.edit_outlined,
                        variant: SarongButtonVariant.outline,
                        onPressed: () {
                          setState(() => _showOverrideBox = true);
                        },
                      ),

                      if (_showOverrideBox) ...[
                        const SizedBox(height: AppSpacing.gutterMd),
                        Container(
                          padding: const EdgeInsets.only(
                            top: AppSpacing.gutterMd,
                          ),
                          decoration: BoxDecoration(
                            border: Border(
                              top: BorderSide(color: p.outlineVariant),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              SarongLabeledField(
                                label: 'Pilih Irban Tujuan',
                                child: DropdownButtonFormField<String>(
                                  initialValue: _selectedIrban,
                                  style: AppTypography.bodyMd(
                                    color: p.onSurface,
                                  ),
                                  dropdownColor: p.surfaceContainerLowest,
                                  items: _irbanOptions
                                      .map(
                                        (opt) => DropdownMenuItem<String>(
                                          value: opt,
                                          child: Text(opt),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (val) {
                                    if (val != null) {
                                      setState(() => _selectedIrban = val);
                                    }
                                  },
                                ),
                              ),
                              const SizedBox(height: AppSpacing.gutterMd),
                              SarongLabeledField(
                                label: 'Alasan Perubahan',
                                child: TextField(
                                  controller: _reasonCtrl,
                                  maxLines: 3,
                                  style: AppTypography.bodyMd(
                                    color: p.onSurface,
                                  ),
                                  decoration: const InputDecoration(
                                    hintText:
                                        'Masukkan alasan perubahan penugasan...',
                                  ),
                                ),
                              ),
                              const SizedBox(height: AppSpacing.gutterMd),
                              SarongButton(
                                label: 'Simpan Catatan & Update Status',
                                variant: SarongButtonVariant.secondary,
                                onPressed: () {
                                  state.verifyTicketAssignment(
                                    ticketNumber: ticket.ticketNumber,
                                    assignedIrban: _selectedIrban,
                                    overrideReason: _reasonCtrl.text.isEmpty
                                        ? 'Penyesuaian kewenangan oleh petugas verifikasi.'
                                        : _reasonCtrl.text,
                                  );
                                  _reasonCtrl.clear();
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Penugasan diubah ke $_selectedIrban & status diperbarui.',
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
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
