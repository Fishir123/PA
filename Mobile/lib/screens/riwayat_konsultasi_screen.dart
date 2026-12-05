import 'package:flutter/material.dart';
import '../core/app_routes.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';
import '../core/widgets/sarong_widgets.dart';
import '../data/app_state.dart';
import '../data/models.dart';

class RiwayatKonsultasiScreen extends StatelessWidget {
  const RiwayatKonsultasiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const RiwayatKonsultasiBody(showBackButton: true),
    );
  }
}

class RiwayatKonsultasiBody extends StatefulWidget {
  final bool showBackButton;

  const RiwayatKonsultasiBody({super.key, this.showBackButton = false});

  @override
  State<RiwayatKonsultasiBody> createState() => _RiwayatKonsultasiBodyState();
}

class _RiwayatKonsultasiBodyState extends State<RiwayatKonsultasiBody> {
  final _searchCtrl = TextEditingController();
  String _selectedFilter = 'Semua';

  static const _filters = [
    'Semua',
    'Menunggu',
    'Diproses',
    'Selesai',
    'Ditolak',
  ];

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  void _openTicket(BuildContext context, ConsultationTicket ticket) {
    if (ticket.inferenceState == InferenceStateType.conflict) {
      Navigator.of(context).pushNamed(
        AppRoutes.konflikAturan,
        arguments: ticket.ticketNumber,
      );
      return;
    }
    if (ticket.inferenceState == InferenceStateType.fallback) {
      Navigator.of(context).pushNamed(
        AppRoutes.fallbackAturan,
        arguments: ticket.ticketNumber,
      );
      return;
    }
    Navigator.of(context).pushNamed(
      AppRoutes.detailTiket,
      arguments: ticket.ticketNumber,
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = SarongPalette.of(context);
    final state = SarongScope.of(context);
    final query = _searchCtrl.text.trim().toLowerCase();

    final filtered = state.tickets.where((t) {
      final matchesFilter =
          _selectedFilter == 'Semua' || t.historyChipGroup == _selectedFilter;
      final matchesQuery = query.isEmpty ||
          t.ticketNumber.toLowerCase().contains(query) ||
          t.category.toLowerCase().contains(query) ||
          t.title.toLowerCase().contains(query);
      return matchesFilter && matchesQuery;
    }).toList();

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
                  if (widget.showBackButton) ...[
                    SarongIconButton(
                      icon: Icons.arrow_back_rounded,
                      onTap: () => Navigator.of(context).maybePop(),
                    ),
                    const SizedBox(width: AppSpacing.gutterMd),
                  ],
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Riwayat Konsultasi',
                          style: AppTypography.headlineMd(color: p.onSurface),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Daftar seluruh pengajuan tiket Anda',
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

        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.pageMargin,
              AppSpacing.gutterLg,
              AppSpacing.pageMargin,
              AppSpacing.gutterXl,
            ),
            children: [
              // Search Input
              TextField(
                controller: _searchCtrl,
                onChanged: (_) => setState(() {}),
                style: AppTypography.bodyMd(color: p.onSurface),
                decoration: InputDecoration(
                  hintText: 'Cari nomor tiket atau judul...',
                  prefixIcon: Icon(
                    Icons.search_rounded,
                    size: 18,
                    color: p.onSurfaceVariant,
                  ),
                  suffixIcon: _searchCtrl.text.isNotEmpty
                      ? IconButton(
                          icon: Icon(
                            Icons.close_rounded,
                            size: 18,
                            color: p.outline,
                          ),
                          onPressed: () {
                            _searchCtrl.clear();
                            setState(() {});
                          },
                        )
                      : null,
                ),
              ),
              const SizedBox(height: AppSpacing.gutterLg),

              // Filter Chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _filters.map((chip) {
                    final active = chip == _selectedFilter;
                    return Padding(
                      padding:
                          const EdgeInsets.only(right: AppSpacing.gutterSm),
                      child: InkWell(
                        borderRadius: AppSpacing.brFull,
                        onTap: () => setState(() => _selectedFilter = chip),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.gutterMd,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: active
                                ? p.primary
                                : p.surfaceContainerLowest,
                            borderRadius: AppSpacing.brFull,
                            border: active
                                ? null
                                : Border.all(color: p.outlineVariant),
                          ),
                          child: Text(
                            chip,
                            style: AppTypography.labelMd(
                              color: active ? p.onPrimary : p.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: AppSpacing.gutterLg),

              if (filtered.isEmpty)
                SarongCard(
                  padding: const EdgeInsets.all(AppSpacing.gutterXl),
                  child: Column(
                    children: [
                      Icon(
                        Icons.search_off_rounded,
                        size: 36,
                        color: p.outline,
                      ),
                      const SizedBox(height: AppSpacing.gutterSm),
                      Text(
                        'Tidak ada tiket yang cocok',
                        style: AppTypography.titleMd(color: p.onSurface),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Ubah kata kunci pencarian atau pilih filter status lainnya.',
                        textAlign: TextAlign.center,
                        style: AppTypography.bodySm(
                          color: p.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                )
              else
                ...List.generate(filtered.length, (index) {
                  final ticket = filtered[index];
                  final isFirstActive =
                      index == 0 && ticket.historyChipGroup == 'Diproses';
                  return Padding(
                    padding:
                        const EdgeInsets.only(bottom: AppSpacing.gutterMd),
                    child: SarongCard(
                      onTap: () => Navigator.of(context).pushNamed(
                        AppRoutes.detailTiket,
                        arguments: ticket.ticketNumber,
                      ),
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
                                      ticket.ticketNumber,
                                      style: AppTypography.monoMd(
                                        color: p.primary,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      ticket.category,
                                      style: AppTypography.titleMd(
                                        color: p.onSurface,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: AppSpacing.gutterSm),
                              SarongStatusBadge(
                                label: ticket.historyChipGroup,
                                variant: ticket.statusVariant,
                                compact: true,
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.gutterMd),
                          Container(
                            padding: const EdgeInsets.only(
                              top: AppSpacing.gutterSm,
                            ),
                            decoration: BoxDecoration(
                              border: Border(
                                top: BorderSide(color: p.outlineVariant),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  ticket.date,
                                  style: AppTypography.bodySm(
                                    color: p.onSurfaceVariant,
                                    tabular: true,
                                  ),
                                ),
                                SarongButton(
                                  label: 'Detail',
                                  fullWidth: false,
                                  compact: true,
                                  variant: isFirstActive
                                      ? SarongButtonVariant.primary
                                      : SarongButtonVariant.outline,
                                  onPressed: () =>
                                      _openTicket(context, ticket),
                                ),
                              ],
                            ),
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
    );
  }
}
