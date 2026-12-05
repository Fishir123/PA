import 'package:flutter/material.dart';
import '../core/app_routes.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';
import '../core/widgets/sarong_widgets.dart';
import '../data/app_state.dart';

class AjukanKonsultasiScreen extends StatefulWidget {
  const AjukanKonsultasiScreen({super.key});

  @override
  State<AjukanKonsultasiScreen> createState() => _AjukanKonsultasiScreenState();
}

class _CategoryOption {
  final String key;
  final String subtitle;
  final IconData icon;

  const _CategoryOption({
    required this.key,
    required this.subtitle,
    required this.icon,
  });
}

class _AjukanKonsultasiScreenState extends State<AjukanKonsultasiScreen> {
  static const List<_CategoryOption> _categories = [
    _CategoryOption(
      key: 'Pengawasan',
      subtitle: 'Audit & reviu kinerja',
      icon: Icons.fact_check_outlined,
    ),
    _CategoryOption(
      key: 'Keuangan',
      subtitle: 'Anggaran & hibah',
      icon: Icons.account_balance_wallet_outlined,
    ),
    _CategoryOption(
      key: 'Pemerintahan',
      subtitle: 'Tata kelola & desa',
      icon: Icons.account_balance_outlined,
    ),
    _CategoryOption(
      key: 'Pengadaan',
      subtitle: 'Barang & jasa',
      icon: Icons.shopping_bag_outlined,
    ),
    _CategoryOption(
      key: 'Kepegawaian',
      subtitle: 'Disiplin & ASN',
      icon: Icons.badge_outlined,
    ),
    _CategoryOption(
      key: 'Lainnya',
      subtitle: 'Konsultasi umum',
      icon: Icons.category_outlined,
    ),
  ];

  int _step = 1;
  String _selectedCategory = 'Pengawasan';
  final _searchCtrl = TextEditingController();
  final _judulCtrl = TextEditingController(
    text: 'Pertanggungjawaban Dana Hibah Daerah TA 2026',
  );
  final _deskripsiCtrl = TextEditingController(
    text:
        'Kami memerlukan pendampingan terkait kelengkapan dokumen SPJ dana hibah daerah sebelum batas akhir pelaporan triwulan IV.',
  );
  final _kronologiCtrl = TextEditingController(
    text:
        'Pencairan tahap II telah dilakukan pada Oktober 2026, namun terdapat penyesuaian rincian belanja pada dua kegiatan.',
  );

  String? _attachmentName = 'Draft_SPJ_Hibah_2026.pdf';
  String? _attachmentSize = '1.4 MB';

  @override
  void dispose() {
    _searchCtrl.dispose();
    _judulCtrl.dispose();
    _deskripsiCtrl.dispose();
    _kronologiCtrl.dispose();
    super.dispose();
  }

  String get _stepSubtitle {
    switch (_step) {
      case 1:
        return 'Langkah 1 dari 3 • Pilih Kategori';
      case 2:
        return 'Langkah 2 dari 3 • Detail Konsultasi';
      default:
        return 'Langkah 3 dari 3 • Konfirmasi';
    }
  }

  String get _summaryCategory =>
      _selectedCategory == 'Pengawasan' ? 'Pengawasan Keuangan' : _selectedCategory;

  void _goToStep(int step) {
    setState(() {
      _step = step.clamp(1, 3);
    });
  }

  void _pickMockAttachment() {
    setState(() {
      if (_attachmentName == null) {
        _attachmentName = 'Draft_SPJ_Hibah_2026.pdf';
        _attachmentSize = '1.4 MB';
      } else {
        _attachmentName = 'Lampiran_Pendukung_Revisi.pdf';
        _attachmentSize = '1.8 MB';
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Berkas $_attachmentName siap dilampirkan.')),
    );
  }

  void _submit() {
    final state = SarongScope.of(context);
    final created = state.submitConsultation(
      categoryKey: _selectedCategory,
      title: _judulCtrl.text,
      description: _deskripsiCtrl.text,
      chronology: _kronologiCtrl.text,
      attachmentName: _attachmentName,
      attachmentSize: _attachmentSize,
    );
    Navigator.of(context).pushReplacementNamed(
      AppRoutes.konsultasiBerhasil,
      arguments: created.ticketNumber,
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = SarongPalette.of(context);

    return Scaffold(
      body: Column(
        children: [
          SarongHeader(
            title: 'Ajukan Konsultasi',
            subtitle: _stepSubtitle,
            onBack: () {
              if (_step > 1) {
                _goToStep(_step - 1);
              } else {
                Navigator.of(context).maybePop();
              }
            },
          ),

          // Stepper Indicator
          Container(
            decoration: BoxDecoration(
              color: p.surfaceContainerLowest,
              border: Border(bottom: BorderSide(color: p.outlineVariant)),
            ),
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.pageMargin,
              AppSpacing.gutterLg,
              AppSpacing.pageMargin,
              AppSpacing.gutterSm,
            ),
            child: Row(
              children: [
                _StepTab(
                  label: '1. Kategori',
                  active: _step >= 1,
                  onTap: () => _goToStep(1),
                ),
                const SizedBox(width: AppSpacing.gutterSm),
                _StepTab(
                  label: '2. Detail',
                  active: _step >= 2,
                  onTap: () => _goToStep(2),
                ),
                const SizedBox(width: AppSpacing.gutterSm),
                _StepTab(
                  label: '3. Konfirmasi',
                  active: _step >= 3,
                  onTap: () => _goToStep(3),
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.pageMargin,
                vertical: AppSpacing.gutterXl,
              ),
              children: [
                if (_step == 1) _buildStep1(p),
                if (_step == 2) _buildStep2(p),
                if (_step == 3) _buildStep3(p),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStep1(SarongPalette p) {
    final q = _searchCtrl.text.trim().toLowerCase();
    final items = _categories.where((c) {
      if (q.isEmpty) return true;
      return c.key.toLowerCase().contains(q) ||
          c.subtitle.toLowerCase().contains(q);
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Apa yang ingin Anda konsultasikan?',
          style: AppTypography.headlineMd(color: p.onSurface),
        ),
        const SizedBox(height: 4),
        Text(
          'Pilih kategori yang paling sesuai agar sistem dapat memetakan kewenangan Irban.',
          style: AppTypography.bodyMd(color: p.onSurfaceVariant),
        ),
        const SizedBox(height: AppSpacing.gutterLg),

        // Search Category
        TextField(
          controller: _searchCtrl,
          onChanged: (_) => setState(() {}),
          style: AppTypography.bodyMd(color: p.onSurface),
          decoration: InputDecoration(
            hintText: 'Cari kategori konsultasi...',
            prefixIcon: Icon(
              Icons.search_rounded,
              size: 18,
              color: p.outline,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.gutterLg),

        // 2-Column Grid of Category Cards
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: items.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: AppSpacing.gutterMd,
            crossAxisSpacing: AppSpacing.gutterMd,
            mainAxisExtent: 126,
          ),
          itemBuilder: (context, index) {
            final item = items[index];
            final selected = item.key == _selectedCategory;
            return SarongCard(
              backgroundColor: selected
                  ? p.secondaryContainer
                  : p.surfaceContainerLowest,
              borderColor: selected ? p.primary : p.outlineVariant,
              borderWidth: selected ? 2.0 : 1.0,
              padding: const EdgeInsets.all(AppSpacing.gutterLg),
              onTap: () => setState(() => _selectedCategory = item.key),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: selected ? p.primary : p.surfaceContainer,
                      borderRadius: AppSpacing.brMd,
                    ),
                    alignment: Alignment.center,
                    child: Icon(
                      item.icon,
                      size: 20,
                      color: selected ? p.onPrimary : p.primary,
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.key,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.titleMd(color: p.onSurface),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item.subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.bodySm(
                          color: p.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),

        const SizedBox(height: AppSpacing.gutterXl),
        SarongButton(
          label: 'Lanjut ke Detail Konsultasi',
          trailingIcon: Icons.arrow_forward_rounded,
          onPressed: () => _goToStep(2),
        ),
      ],
    );
  }

  Widget _buildStep2(SarongPalette p) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Detail Konsultasi',
          style: AppTypography.headlineMd(color: p.onSurface),
        ),
        const SizedBox(height: 4),
        Text(
          'Lengkapi informasi permasalahan untuk mempercepat proses verifikasi.',
          style: AppTypography.bodyMd(color: p.onSurfaceVariant),
        ),
        const SizedBox(height: AppSpacing.gutterLg),

        SarongLabeledField(
          label: 'Judul Konsultasi',
          child: TextField(
            controller: _judulCtrl,
            style: AppTypography.bodyMd(color: p.onSurface),
            decoration: const InputDecoration(
              hintText: 'Masukkan judul konsultasi',
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.gutterLg),

        SarongLabeledField(
          label: 'Deskripsi Permasalahan',
          child: TextField(
            controller: _deskripsiCtrl,
            maxLines: 4,
            style: AppTypography.bodyMd(color: p.onSurface),
            decoration: const InputDecoration(
              hintText:
                  'Jelaskan permasalahan atau hal yang ingin dikonsultasikan...',
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.gutterLg),

        SarongLabeledField(
          label: 'Kronologi / Konteks',
          child: TextField(
            controller: _kronologiCtrl,
            maxLines: 3,
            style: AppTypography.bodyMd(color: p.onSurface),
            decoration: const InputDecoration(
              hintText: 'Tuliskan urutan kejadian atau konteks pendukung...',
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.gutterLg),

        // Upload Lampiran
        Text(
          'Lampiran Dokumen Pendukung',
          style: AppTypography.labelMd(color: p.onSurface),
        ),
        const SizedBox(height: AppSpacing.gutterSm),
        InkWell(
          borderRadius: AppSpacing.brMd,
          onTap: _pickMockAttachment,
          child: CustomPaint(
            painter: _DashedRectPainter(
              color: p.outlineVariant,
              radius: AppSpacing.radiusMd,
            ),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.gutterLg),
              decoration: BoxDecoration(
                color: p.surfaceContainerLowest,
                borderRadius: AppSpacing.brMd,
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.upload_file_rounded,
                    size: 28,
                    color: p.primary,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Unggah Dokumen (PDF, JPG, PNG)',
                    style: AppTypography.labelMd(color: p.primary),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Maksimal 10 MB per berkas',
                    style: AppTypography.bodySm(color: p.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ),
        ),

        if (_attachmentName != null) ...[
          const SizedBox(height: AppSpacing.gutterSm),
          SarongCard(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.gutterMd,
              vertical: AppSpacing.gutterSm,
            ),
            child: Row(
              children: [
                Icon(
                  Icons.picture_as_pdf_outlined,
                  size: 20,
                  color: p.primary,
                ),
                const SizedBox(width: AppSpacing.gutterSm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _attachmentName!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.labelMd(color: p.onSurface),
                      ),
                      Text(
                        _attachmentSize ?? '',
                        style: AppTypography.bodySm(color: p.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Hapus lampiran',
                  onPressed: () => setState(() {
                    _attachmentName = null;
                    _attachmentSize = null;
                  }),
                  icon: Icon(Icons.close_rounded, size: 18, color: p.outline),
                ),
              ],
            ),
          ),
        ],

        const SizedBox(height: AppSpacing.gutterXl),
        Row(
          children: [
            Expanded(
              child: SarongButton(
                label: 'Kembali',
                variant: SarongButtonVariant.outline,
                onPressed: () => _goToStep(1),
              ),
            ),
            const SizedBox(width: AppSpacing.gutterMd),
            Expanded(
              child: SarongButton(
                label: 'Lanjut',
                onPressed: () => _goToStep(3),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStep3(SarongPalette p) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Konfirmasi Pengajuan',
          style: AppTypography.headlineMd(color: p.onSurface),
        ),
        const SizedBox(height: 4),
        Text(
          'Periksa kembali ringkasan data konsultasi Anda sebelum dikirim.',
          style: AppTypography.bodyMd(color: p.onSurfaceVariant),
        ),
        const SizedBox(height: AppSpacing.gutterLg),

        // Summary Card
        SarongCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Kategori',
                style: AppTypography.labelSm(color: p.onSurfaceVariant),
              ),
              const SizedBox(height: 4),
              Text(
                _summaryCategory,
                style: AppTypography.titleMd(color: p.primary),
              ),
              const SizedBox(height: AppSpacing.gutterMd),
              const Divider(height: 1),
              const SizedBox(height: AppSpacing.gutterMd),

              Text(
                'Judul Konsultasi',
                style: AppTypography.labelSm(color: p.onSurfaceVariant),
              ),
              const SizedBox(height: 4),
              Text(
                _judulCtrl.text,
                style: AppTypography.bodyMd(color: p.onSurface, weight: 500),
              ),
              const SizedBox(height: AppSpacing.gutterMd),
              const Divider(height: 1),
              const SizedBox(height: AppSpacing.gutterMd),

              Text(
                'Deskripsi',
                style: AppTypography.labelSm(color: p.onSurfaceVariant),
              ),
              const SizedBox(height: 4),
              Text(
                _deskripsiCtrl.text,
                style: AppTypography.bodyMd(color: p.onSurfaceVariant),
              ),

              if (_attachmentName != null) ...[
                const SizedBox(height: AppSpacing.gutterMd),
                const Divider(height: 1),
                const SizedBox(height: AppSpacing.gutterMd),
                Text(
                  'Lampiran',
                  style: AppTypography.labelSm(color: p.onSurfaceVariant),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(
                      Icons.picture_as_pdf_outlined,
                      size: 18,
                      color: p.primary,
                    ),
                    const SizedBox(width: AppSpacing.gutterSm),
                    Expanded(
                      child: Text(
                        _attachmentName!,
                        style: AppTypography.labelMd(color: p.primary),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.gutterLg),
        const SarongAlert(
          variant: SarongAlertVariant.info,
          message: 'Data konsultasi akan diproses oleh petugas Inspektorat.',
        ),

        const SizedBox(height: AppSpacing.gutterXl),
        Row(
          children: [
            Expanded(
              child: SarongButton(
                label: 'Ubah Data',
                variant: SarongButtonVariant.outline,
                onPressed: () => _goToStep(2),
              ),
            ),
            const SizedBox(width: AppSpacing.gutterMd),
            Expanded(
              child: SarongButton(
                label: 'Kirim Konsultasi',
                onPressed: _submit,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _StepTab extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _StepTab({
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final p = SarongPalette.of(context);
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: AppSpacing.brSm,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 6,
                decoration: BoxDecoration(
                  color: active ? p.primary : p.surfaceContainerHigh,
                  borderRadius: AppSpacing.brFull,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                label,
                style: AppTypography.labelSm(
                  color: active ? p.primary : p.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashedRectPainter extends CustomPainter {
  final Color color;
  final double radius;

  _DashedRectPainter({required this.color, required this.radius});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;

    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );
    final path = Path()..addRRect(rrect);
    for (final metric in path.computeMetrics()) {
      double distance = 0;
      const dashLength = 6.0;
      const dashGap = 4.0;
      while (distance < metric.length) {
        final next = (distance + dashLength).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(distance, next), paint);
        distance += dashLength + dashGap;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedRectPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.radius != radius;
}
