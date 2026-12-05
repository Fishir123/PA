import 'package:flutter/material.dart';
import '../core/app_routes.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';
import '../core/widgets/sarong_widgets.dart';
import '../data/app_state.dart';
import '../data/models.dart';

class ProfilTimScreen extends StatefulWidget {
  const ProfilTimScreen({super.key});

  @override
  State<ProfilTimScreen> createState() => _ProfilTimScreenState();
}

class _ProfilTimScreenState extends State<ProfilTimScreen> {
  String _selectedFilter = 'Semua';

  static const _filters = ['Semua', 'Irban', 'Tim Pemeriksa', 'Lainnya'];

  void _showMemberDetail(BuildContext context, TeamMember member) {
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
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: p.primary,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    member.initials,
                    style: AppTypography.titleMd(color: p.onPrimary),
                  ),
                ),
                const SizedBox(width: AppSpacing.gutterMd),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        member.name,
                        style: AppTypography.titleLg(color: p.onSurface),
                      ),
                      Text(
                        member.role,
                        style: AppTypography.bodySm(
                          color: p.primary,
                          weight: 500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.gutterMd),
            SarongStatusBadge(
              label: member.badgeDomain,
              variant: SarongBadgeVariant.secondary,
              showDot: false,
            ),
            const SizedBox(height: AppSpacing.gutterMd),
            Text(
              member.description,
              style: AppTypography.bodyMd(color: p.onSurfaceVariant),
            ),
            const SizedBox(height: AppSpacing.gutterXl),
            SarongButton(
              label: 'Ajukan Konsultasi Terkait',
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
    final members = SarongScope.of(context).teamMembers.where((m) {
      return _selectedFilter == 'Semua' || m.filterGroup == _selectedFilter;
    }).toList();

    return Scaffold(
      body: Column(
        children: [
          SarongHeader(
            title: 'Tim Inspektorat',
            subtitle: 'Profil Irban & Bidang Kewenangan',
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
                          onTap: () =>
                              setState(() => _selectedFilter = chip),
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
                                color:
                                    active ? p.onPrimary : p.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),

                const SizedBox(height: AppSpacing.gutterLg),

                if (members.isEmpty)
                  SarongCard(
                    padding: const EdgeInsets.all(AppSpacing.gutterXl),
                    child: Center(
                      child: Text(
                        'Belum ada data tim pada kategori $_selectedFilter.',
                        style: AppTypography.bodyMd(
                          color: p.onSurfaceVariant,
                        ),
                      ),
                    ),
                  )
                else
                  ...members.map((member) {
                    return Padding(
                      padding:
                          const EdgeInsets.only(bottom: AppSpacing.gutterMd),
                      child: SarongCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    color: member.primaryAvatar
                                        ? p.primary
                                        : p.secondaryContainer,
                                    shape: BoxShape.circle,
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    member.initials,
                                    style: AppTypography.titleMd(
                                      color: member.primaryAvatar
                                          ? p.onPrimary
                                          : p.onSecondaryContainer,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.gutterMd),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        member.name,
                                        style: AppTypography.titleMd(
                                          color: p.onSurface,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        member.role,
                                        style: AppTypography.bodySm(
                                          color: p.primary,
                                          weight: 500,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 3,
                                        ),
                                        decoration: BoxDecoration(
                                          color: p.secondaryContainer,
                                          borderRadius: AppSpacing.brFull,
                                        ),
                                        child: Text(
                                          member.badgeDomain,
                                          style: AppTypography.labelSm(
                                            color: p.onSecondaryContainer,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.gutterMd),
                            Text(
                              member.description,
                              style: AppTypography.bodyMd(
                                color: p.onSurfaceVariant,
                              ),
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
                              alignment: Alignment.centerRight,
                              child: SarongButton(
                                label: 'Lihat Detail',
                                variant: SarongButtonVariant.outline,
                                fullWidth: false,
                                compact: true,
                                onPressed: () =>
                                    _showMemberDetail(context, member),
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
      ),
    );
  }
}
