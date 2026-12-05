import 'package:flutter/material.dart';
import '../core/widgets/sarong_widgets.dart';
import 'models.dart';

class AppState extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  ThemeMode get themeMode => _themeMode;

  void toggleThemeMode() {
    _themeMode =
        _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  UserProfile _user = const UserProfile(
    initials: 'AF',
    fullName: 'Ahmad Fauzi, S.AP',
    email: 'ahmad.fauzi@pamekasankab.go.id',
    phone: '0812-3456-7890',
    unit: 'Sekretariat Daerah Kab. Pamekasan',
  );
  UserProfile get user => _user;

  void updateProfile({
    required String fullName,
    required String email,
    required String phone,
    required String unit,
  }) {
    _user = _user.copyWith(
      fullName: fullName,
      email: email,
      phone: phone,
      unit: unit,
    );
    notifyListeners();
  }

  final List<ConsultationTicket> _tickets = [
    const ConsultationTicket(
      ticketNumber: 'TKT-2026-00125',
      category: 'Pengawasan Keuangan',
      title: 'Pertanggungjawaban Dana Hibah Daerah TA 2026',
      description:
          'Kami memerlukan pendampingan terkait kelengkapan dokumen SPJ dana hibah daerah sebelum batas akhir pelaporan triwulan IV.',
      chronology:
          'Pencairan tahap II telah dilakukan pada Oktober 2026, namun terdapat penyesuaian rincian belanja pada dua kegiatan.',
      attachmentName: 'Draft_SPJ_Hibah_2026.pdf',
      attachmentSize: '1.4 MB',
      date: '03 Desember 2026',
      submittedAtTime: '03 Des 2026, 08:15',
      deadlineDate: '05 Desember 2026',
      responseDeadline: '05 Des 2026, 08:15',
      actualResponseTime: '55 Menit',
      slaRemaining: '1 Hari 4 Jam',
      slaSummaryLabel: '2 Hari Kerja',
      slaStatusText: 'Terpenuhi (On Track)',
      slaBadgeVariant: SarongBadgeVariant.success,
      slaBadgeLabel: 'Dalam SLA',
      priority: 'Normal',
      statusLabel: 'Sedang Diproses',
      historyChipGroup: 'Diproses',
      statusVariant: SarongBadgeVariant.process,
      progressStep5: 3,
      progressStage6: 5,
      currentStageName: 'Tindak Lanjut',
      inferenceState: InferenceStateType.normal,
      recommendedIrban: 'Irban Bidang Keuangan',
      recommendationVerificationStatus: 'Menunggu Petugas',
      initialFact: 'Kategori = Pengawasan Keuangan',
      ruleSteps: [
        RuleStep(
          label: 'Aturan 1',
          ifCondition: 'kategori = Pengawasan Keuangan',
          thenResult: 'kewenangan = Keuangan',
        ),
        RuleStep(
          label: 'Aturan 2',
          ifCondition: 'kewenangan = Keuangan',
          thenResult: 'kandidat = Irban Keuangan',
        ),
      ],
      finalInferenceResult: 'Rekomendasi: Irban Keuangan',
      conflictCandidates: [],
      followUpTitle: 'Melengkapi Berita Acara Rekonsiliasi SPJ Hibah',
      followUpDescription:
          'Unggah revisi rincian belanja kegiatan dan berita acara yang telah ditandatangani oleh bendahara pengeluaran.',
      followUpStatus: 'Sedang diproses',
      stageNotes: [
        StageNote(
          title: 'Konsultasi & Arahan',
          statusLabel: 'Selesai',
          dateAndActor: '03 Des 2026 • Irban Bidang Keuangan',
          note:
              'Telah dilakukan telaah dokumen awal; diperlukan penyesuaian kode rekening belanja hibah sesuai Permendagri terbaru.',
        ),
        StageNote(
          title: 'Penugasan Irban',
          statusLabel: 'Selesai',
          dateAndActor: '03 Des 2026 • Petugas Verifikasi',
          note:
              'Rekomendasi sistem (Irban Bidang Keuangan) disetujui oleh petugas berwenang.',
        ),
      ],
      timeline: [
        TimelineItem(
          title: 'Konsultasi Dikirim',
          time: '08:15 WIB',
          date: '03 Desember 2026',
          description: 'Permohonan dan lampiran berhasil diterima sistem.',
          status: TimelineNodeStatus.done,
        ),
        TimelineItem(
          title: 'Verifikasi',
          time: '09:10 WIB',
          date: '03 Desember 2026',
          description:
              'Kelengkapan berkas diverifikasi oleh Petugas Layanan.',
          status: TimelineNodeStatus.done,
        ),
        TimelineItem(
          title: 'Penugasan Irban',
          time: '09:24 WIB',
          date: '03 Desember 2026',
          description:
              'Sistem merekomendasikan Irban Bidang Keuangan; menunggu verifikasi penugasan.',
          status: TimelineNodeStatus.active,
        ),
        TimelineItem(
          title: 'Proses Konsultasi',
          description: 'Menunggu penugasan Irban disetujui.',
          status: TimelineNodeStatus.pending,
        ),
        TimelineItem(
          title: 'Tindak Lanjut',
          description:
              'Arahan dan rekomendasi perbaikan akan dicatat di sini.',
          status: TimelineNodeStatus.pending,
        ),
        TimelineItem(
          title: 'Selesai',
          description: 'Tiket ditutup setelah tindak lanjut terpenuhi.',
          status: TimelineNodeStatus.pending,
        ),
      ],
      applicantName: 'Ahmad Fauzi, S.AP',
      applicantUnit: 'Sekretariat Daerah Kab. Pamekasan',
    ),
    const ConsultationTicket(
      ticketNumber: 'TKT-2026-00118',
      category: 'Tata Kelola Desa',
      title: 'Penataan Aset & Administrasi APBDes Tahun Berjalan',
      description:
          'Konsultasi tata cara pencatatan aset desa hasil pengadaan bersama masyarakat.',
      chronology:
          'Pemerintah desa telah menyelesaikan musyawarah desa dan membutuhkan telaah administrasi.',
      attachmentName: 'Rekap_Aset_Desa_2026.pdf',
      attachmentSize: '980 KB',
      date: '24 November 2026',
      submittedAtTime: '24 Nov 2026, 09:00',
      deadlineDate: '26 November 2026',
      responseDeadline: '26 Nov 2026, 09:00',
      actualResponseTime: '40 Menit',
      slaRemaining: 'Selesai Tepat Waktu',
      slaSummaryLabel: '2 Hari Kerja',
      slaStatusText: 'Terpenuhi (Selesai)',
      slaBadgeVariant: SarongBadgeVariant.success,
      slaBadgeLabel: 'Dalam SLA',
      priority: 'Normal',
      statusLabel: 'Selesai',
      historyChipGroup: 'Selesai',
      statusVariant: SarongBadgeVariant.success,
      progressStep5: 5,
      progressStage6: 6,
      currentStageName: 'Selesai',
      inferenceState: InferenceStateType.normal,
      recommendedIrban: 'Irban Bidang Pemerintahan',
      recommendationVerificationStatus: 'Terverifikasi Petugas',
      initialFact: 'Kategori = Pemerintahan & Desa',
      ruleSteps: [
        RuleStep(
          label: 'Aturan 1',
          ifCondition: 'kategori = Pemerintahan & Desa',
          thenResult: 'kewenangan = Pemerintahan',
        ),
        RuleStep(
          label: 'Aturan 2',
          ifCondition: 'kewenangan = Pemerintahan',
          thenResult: 'kandidat = Irban Bidang Pemerintahan',
        ),
      ],
      finalInferenceResult: 'Rekomendasi: Irban Bidang Pemerintahan',
      conflictCandidates: [],
      followUpTitle: 'Berita Acara Penataan Aset Desa Terverifikasi',
      followUpDescription:
          'Seluruh dokumen tindak lanjut telah diverifikasi dan dinyatakan lengkap.',
      followUpStatus: 'Selesai',
      stageNotes: [
        StageNote(
          title: 'Penutupan Tiket',
          statusLabel: 'Selesai',
          dateAndActor: '26 Nov 2026 • Irban Bidang Pemerintahan',
          note:
              'Dokumen administrasi APBDes dan inventarisasi aset desa telah sesuai ketentuan.',
        ),
      ],
      timeline: [
        TimelineItem(
          title: 'Konsultasi Dikirim',
          time: '09:00 WIB',
          date: '24 November 2026',
          description: 'Permohonan konsultasi diterima.',
          status: TimelineNodeStatus.done,
        ),
        TimelineItem(
          title: 'Verifikasi & Penugasan',
          time: '09:40 WIB',
          date: '24 November 2026',
          description: 'Ditugaskan kepada Irban Bidang Pemerintahan.',
          status: TimelineNodeStatus.done,
        ),
        TimelineItem(
          title: 'Selesai',
          time: '14:20 WIB',
          date: '26 November 2026',
          description: 'Konsultasi dan tindak lanjut dinyatakan selesai.',
          status: TimelineNodeStatus.done,
        ),
      ],
      applicantName: 'Ahmad Fauzi, S.AP',
      applicantUnit: 'Sekretariat Daerah Kab. Pamekasan',
    ),
    const ConsultationTicket(
      ticketNumber: 'TKT-2026-00126',
      category: 'Pengadaan Barang & Jasa',
      title: 'Pengadaan Konstruksi Balai Desa Nilai Anggaran Tinggi',
      description:
          'Konsultasi mekanisme reviu HPS untuk pengadaan konstruksi pada Pemerintah Desa dengan nilai anggaran tinggi.',
      chronology:
          'Terdapat irisan kewenangan antara nilai anggaran tinggi dan objek pemeriksaan Pemerintah Desa.',
      attachmentName: 'Dokumen_HPS_Konstruksi.pdf',
      attachmentSize: '2.1 MB',
      date: '02 Desember 2026',
      submittedAtTime: '02 Des 2026, 13:30',
      deadlineDate: '04 Desember 2026',
      responseDeadline: '04 Des 2026, 13:30',
      actualResponseTime: 'Menunggu Verifikasi',
      slaRemaining: '5 Jam 30 Menit',
      slaSummaryLabel: '2 Hari Kerja',
      slaStatusText: 'Mendekati Batas SLA',
      slaBadgeVariant: SarongBadgeVariant.waiting,
      slaBadgeLabel: 'Mendekati Batas',
      priority: 'Tinggi',
      statusLabel: 'Menunggu Verifikasi',
      historyChipGroup: 'Menunggu',
      statusVariant: SarongBadgeVariant.waiting,
      progressStep5: 2,
      progressStage6: 3,
      currentStageName: 'Penugasan Irban',
      inferenceState: InferenceStateType.conflict,
      recommendedIrban: 'Konflik Kandidat (Irban A vs Irban B)',
      recommendationVerificationStatus: 'Membutuhkan Verifikasi Petugas',
      initialFact: 'Kategori = Pengadaan & Objek = Pemerintah Desa',
      ruleSteps: [
        RuleStep(
          label: 'Aturan A',
          ifCondition: 'kategori = Pengadaan & nilai_anggaran = Tinggi',
          thenResult: 'kandidat = Irban A (Bidang Keuangan)',
        ),
        RuleStep(
          label: 'Aturan B',
          ifCondition: 'objek = Pemerintah Desa',
          thenResult: 'kandidat = Irban B (Bidang Pemerintahan)',
        ),
      ],
      finalInferenceResult: 'Konflik Aturan — Menunggu Keputusan Petugas',
      conflictCandidates: [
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
      ],
      followUpTitle: 'Menunggu Keputusan Penugasan Irban',
      followUpDescription:
          'Petugas verifikasi sedang meninjau konflik aturan antara Irban A dan Irban B.',
      followUpStatus: 'Menunggu',
      stageNotes: [
        StageNote(
          title: 'Deteksi Konflik Forward Chaining',
          statusLabel: 'Menunggu',
          dateAndActor: '02 Des 2026 • Mesin Inferensi',
          note:
              'Dua aturan aktif secara bersamaan. Diperlukan verifikasi manual oleh petugas berwenang.',
        ),
      ],
      timeline: [
        TimelineItem(
          title: 'Konsultasi Dikirim',
          time: '13:30 WIB',
          date: '02 Desember 2026',
          description: 'Permohonan diterima sistem.',
          status: TimelineNodeStatus.done,
        ),
        TimelineItem(
          title: 'Penugasan Irban (Konflik Aturan)',
          time: '13:31 WIB',
          date: '02 Desember 2026',
          description:
              'Lebih dari satu aturan terpenuhi; membutuhkan verifikasi petugas.',
          status: TimelineNodeStatus.active,
        ),
        TimelineItem(
          title: 'Proses Konsultasi',
          description: 'Menunggu keputusan penugasan petugas.',
          status: TimelineNodeStatus.pending,
        ),
      ],
      applicantName: 'Ahmad Fauzi, S.AP',
      applicantUnit: 'Sekretariat Daerah Kab. Pamekasan',
    ),
    const ConsultationTicket(
      ticketNumber: 'TKT-2026-00127',
      category: 'Lainnya',
      title: 'Koordinasi Lintas Perangkat Daerah Program Inovasi Publik',
      description:
          'Permohonan konsultasi umum terkait kolaborasi program lintas OPD yang belum tercakup dalam kategori khusus.',
      chronology:
          'Inisiatif baru tingkat kabupaten pada triwulan berjalan.',
      date: '01 Desember 2026',
      submittedAtTime: '01 Des 2026, 10:15',
      deadlineDate: '03 Desember 2026',
      responseDeadline: '03 Des 2026, 10:15',
      actualResponseTime: 'Menunggu Peninjauan Manual',
      slaRemaining: '12 Jam',
      slaSummaryLabel: '2 Hari Kerja',
      slaStatusText: 'Dalam Peninjauan',
      slaBadgeVariant: SarongBadgeVariant.waiting,
      slaBadgeLabel: 'Menunggu Verifikasi',
      priority: 'Normal',
      statusLabel: 'Menunggu Verifikasi',
      historyChipGroup: 'Menunggu',
      statusVariant: SarongBadgeVariant.waiting,
      progressStep5: 2,
      progressStage6: 2,
      currentStageName: 'Verifikasi Manual',
      inferenceState: InferenceStateType.fallback,
      recommendedIrban: 'Belum Tersedia (Fallback Manual)',
      recommendationVerificationStatus: 'Menunggu Verifikasi Petugas',
      initialFact: 'Kategori = Lainnya (Konsultasi Umum)',
      ruleSteps: [],
      finalInferenceResult: 'Rekomendasi Belum Tersedia',
      conflictCandidates: [],
      followUpTitle: 'Peninjauan Manual oleh Petugas Inspektorat',
      followUpDescription:
          'Petugas Inspektorat akan meninjau deskripsi kasus secara manual dan menentukan penugasan Irban yang berwenang.',
      followUpStatus: 'Menunggu',
      stageNotes: [
        StageNote(
          title: 'Fallback Sistem Pakar',
          statusLabel: 'Manual',
          dateAndActor: '01 Des 2026 • Sistem SARONG ANKER',
          note:
              'Belum ditemukan aturan IF–THEN spesifik. Dialihkan ke verifikasi petugas layanan.',
        ),
      ],
      timeline: [
        TimelineItem(
          title: 'Konsultasi Dikirim',
          time: '10:15 WIB',
          date: '01 Desember 2026',
          description: 'Permohonan konsultasi umum diterima.',
          status: TimelineNodeStatus.done,
        ),
        TimelineItem(
          title: 'Menunggu Verifikasi Petugas',
          time: '10:16 WIB',
          date: '01 Desember 2026',
          description:
              'Belum ditemukan aturan yang sesuai; menunggu penugasan manual petugas.',
          status: TimelineNodeStatus.active,
        ),
      ],
      applicantName: 'Ahmad Fauzi, S.AP',
      applicantUnit: 'Sekretariat Daerah Kab. Pamekasan',
    ),
  ];

  List<ConsultationTicket> get tickets => List.unmodifiable(_tickets);

  ConsultationTicket get primaryTicket => _tickets.first;

  ConsultationTicket ticketByNumber(String? number) {
    if (number == null) return _tickets.first;
    return _tickets.firstWhere(
      (t) => t.ticketNumber == number,
      orElse: () => _tickets.first,
    );
  }

  int _ticketSequence = 128;

  /// Mesin Forward Chaining saat pengguna mengajukan konsultasi baru.
  ConsultationTicket submitConsultation({
    required String categoryKey,
    required String title,
    required String description,
    required String chronology,
    String? attachmentName,
    String? attachmentSize,
  }) {
    final number = 'TKT-2026-${_ticketSequence.toString().padLeft(5, '0')}';
    _ticketSequence++;

    InferenceStateType stateType = InferenceStateType.normal;
    String displayCategory = categoryKey;
    String recommendedIrban = 'Irban Bidang Keuangan';
    List<RuleStep> rules = [];
    List<ConflictCandidate> conflicts = [];
    String finalResult = '';

    if (categoryKey == 'Pengawasan' || categoryKey == 'Keuangan') {
      displayCategory =
          categoryKey == 'Pengawasan' ? 'Pengawasan Keuangan' : 'Keuangan';
      recommendedIrban = 'Irban Bidang Keuangan';
      rules = [
        RuleStep(
          label: 'Aturan 1',
          ifCondition: 'kategori = $displayCategory',
          thenResult: 'kewenangan = Keuangan',
        ),
        const RuleStep(
          label: 'Aturan 2',
          ifCondition: 'kewenangan = Keuangan',
          thenResult: 'kandidat = Irban Keuangan',
        ),
      ];
      finalResult = 'Rekomendasi: Irban Keuangan';
    } else if (categoryKey == 'Pemerintahan') {
      displayCategory = 'Pemerintahan';
      recommendedIrban = 'Irban Bidang Pemerintahan';
      rules = const [
        RuleStep(
          label: 'Aturan 1',
          ifCondition: 'kategori = Pemerintahan',
          thenResult: 'kewenangan = Pemerintahan & Desa',
        ),
        RuleStep(
          label: 'Aturan 2',
          ifCondition: 'kewenangan = Pemerintahan & Desa',
          thenResult: 'kandidat = Irban Bidang Pemerintahan',
        ),
      ];
      finalResult = 'Rekomendasi: Irban Bidang Pemerintahan';
    } else if (categoryKey == 'Kepegawaian') {
      displayCategory = 'Kepegawaian';
      recommendedIrban = 'Inspektur Pembantu Khusus';
      rules = const [
        RuleStep(
          label: 'Aturan 1',
          ifCondition: 'kategori = Kepegawaian',
          thenResult: 'kewenangan = Disiplin & ASN',
        ),
        RuleStep(
          label: 'Aturan 2',
          ifCondition: 'kewenangan = Disiplin & ASN',
          thenResult: 'kandidat = Inspektur Pembantu Khusus',
        ),
      ];
      finalResult = 'Rekomendasi: Inspektur Pembantu Khusus';
    } else if (categoryKey == 'Pengadaan') {
      displayCategory = 'Pengadaan Barang & Jasa';
      if (description.toLowerCase().contains('desa') ||
          chronology.toLowerCase().contains('desa')) {
        stateType = InferenceStateType.conflict;
        recommendedIrban = 'Konflik Kandidat (Irban A vs Irban B)';
        conflicts = const [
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
        finalResult = 'Konflik Aturan — Menunggu Keputusan Petugas';
      } else {
        recommendedIrban = 'Inspektur Pembantu Khusus';
        rules = const [
          RuleStep(
            label: 'Aturan 1',
            ifCondition: 'kategori = Pengadaan Barang & Jasa',
            thenResult: 'kewenangan = Pengadaan',
          ),
          RuleStep(
            label: 'Aturan 2',
            ifCondition: 'kewenangan = Pengadaan',
            thenResult: 'kandidat = Inspektur Pembantu Khusus',
          ),
        ];
        finalResult = 'Rekomendasi: Inspektur Pembantu Khusus';
      }
    } else {
      displayCategory = 'Lainnya';
      stateType = InferenceStateType.fallback;
      recommendedIrban = 'Belum Tersedia (Fallback Manual)';
      finalResult = 'Rekomendasi Belum Tersedia';
    }

    final newTicket = ConsultationTicket(
      ticketNumber: number,
      category: displayCategory,
      title: title.trim().isEmpty ? 'Konsultasi $displayCategory' : title.trim(),
      description: description.trim(),
      chronology: chronology.trim(),
      attachmentName: attachmentName,
      attachmentSize: attachmentSize,
      date: '03 Desember 2026',
      submittedAtTime: '03 Des 2026, 10:05',
      deadlineDate: '05 Desember 2026',
      responseDeadline: '05 Des 2026, 10:05',
      actualResponseTime: 'Menunggu Verifikasi',
      slaRemaining: '2 Hari 0 Jam',
      slaSummaryLabel: '2 Hari Kerja',
      slaStatusText: 'Dalam SLA (Baru)',
      slaBadgeVariant: SarongBadgeVariant.success,
      slaBadgeLabel: 'Dalam SLA',
      priority: 'Normal',
      statusLabel: 'Menunggu Verifikasi',
      historyChipGroup: 'Menunggu',
      statusVariant: SarongBadgeVariant.waiting,
      progressStep5: 1,
      progressStage6: 1,
      currentStageName: 'Pengajuan',
      inferenceState: stateType,
      recommendedIrban: recommendedIrban,
      recommendationVerificationStatus: 'Menunggu Verifikasi Petugas',
      initialFact: 'Kategori = $displayCategory',
      ruleSteps: rules,
      finalInferenceResult: finalResult,
      conflictCandidates: conflicts,
      followUpTitle: 'Menunggu Verifikasi Awal Petugas',
      followUpDescription:
          'Permohonan Anda telah masuk antrean verifikasi Inspektorat Daerah Kabupaten Pamekasan.',
      followUpStatus: 'Menunggu',
      stageNotes: [
        StageNote(
          title: 'Pengajuan Diterima',
          statusLabel: 'Baru',
          dateAndActor: '03 Des 2026 • Sistem SARONG ANKER',
          note: 'Nomor tiket $number diterbitkan dan siap diverifikasi petugas.',
        ),
      ],
      timeline: const [
        TimelineItem(
          title: 'Konsultasi Dikirim',
          time: '10:05 WIB',
          date: '03 Desember 2026',
          description: 'Permohonan dan lampiran berhasil diterima sistem.',
          status: TimelineNodeStatus.done,
        ),
        TimelineItem(
          title: 'Verifikasi',
          description: 'Menunggu pemeriksaan berkas oleh Petugas Layanan.',
          status: TimelineNodeStatus.active,
        ),
        TimelineItem(
          title: 'Penugasan Irban',
          description: 'Menunggu verifikasi rekomendasi penugasan.',
          status: TimelineNodeStatus.pending,
        ),
        TimelineItem(
          title: 'Proses Konsultasi',
          description: 'Menunggu penugasan Irban disetujui.',
          status: TimelineNodeStatus.pending,
        ),
        TimelineItem(
          title: 'Tindak Lanjut',
          description: 'Arahan dan rekomendasi perbaikan akan dicatat di sini.',
          status: TimelineNodeStatus.pending,
        ),
        TimelineItem(
          title: 'Selesai',
          description: 'Tiket ditutup setelah tindak lanjut terpenuhi.',
          status: TimelineNodeStatus.pending,
        ),
      ],
      applicantName: _user.fullName,
      applicantUnit: _user.unit,
    );

    _tickets.insert(0, newTicket);
    _notifications.insert(
      0,
      AppNotificationItem(
        id: 'notif_${DateTime.now().millisecondsSinceEpoch}',
        title: 'Konsultasi terkirim',
        message: '$number berhasil diterbitkan dan menunggu verifikasi.',
        timestamp: '03 Des 2026 • 10:05 WIB',
        unread: true,
        ticketNumber: number,
        target: NotificationTarget.detailTiket,
      ),
    );
    notifyListeners();
    return newTicket;
  }

  /// Verifikasi atau ubah penugasan oleh Admin / Petugas.
  void verifyTicketAssignment({
    required String ticketNumber,
    required String assignedIrban,
    String? overrideReason,
  }) {
    final idx = _tickets.indexWhere((t) => t.ticketNumber == ticketNumber);
    if (idx == -1) return;
    final current = _tickets[idx];

    final updatedNotes = [
      StageNote(
        title: overrideReason != null && overrideReason.trim().isNotEmpty
            ? 'Perubahan Penugasan Petugas'
            : 'Verifikasi Penugasan Petugas',
        statusLabel: 'Selesai',
        dateAndActor: '03 Des 2026 • Petugas Verifikasi',
        note: overrideReason != null && overrideReason.trim().isNotEmpty
            ? 'Ditugaskan ke $assignedIrban. Alasan: ${overrideReason.trim()}'
            : 'Rekomendasi sistem ($assignedIrban) diterima dan diverifikasi petugas.',
      ),
      ...current.stageNotes,
    ];

    _tickets[idx] = current.copyWith(
      statusLabel: 'Sedang Diproses',
      historyChipGroup: 'Diproses',
      statusVariant: SarongBadgeVariant.process,
      progressStep5: 4,
      progressStage6: 4,
      currentStageName: 'Proses Konsultasi',
      inferenceState: InferenceStateType.normal,
      recommendedIrban: assignedIrban,
      recommendationVerificationStatus: 'Terverifikasi Petugas',
      stageNotes: updatedNotes,
      adminOverrideReason: overrideReason,
    );

    _notifications.insert(
      0,
      AppNotificationItem(
        id: 'notif_ver_${DateTime.now().millisecondsSinceEpoch}',
        title: 'Penugasan diverifikasi',
        message: '$ticketNumber telah ditugaskan kepada $assignedIrban.',
        timestamp: '03 Des 2026 • Baru saja',
        unread: true,
        ticketNumber: ticketNumber,
        target: NotificationTarget.detailTiket,
      ),
    );
    notifyListeners();
  }

  final List<AppNotificationItem> _notifications = [
    const AppNotificationItem(
      id: 'n1',
      title: 'Tiket diperbarui',
      message: 'TKT-2026-00125 telah diverifikasi.',
      timestamp: '03 Des 2026 • 09:10 WIB',
      unread: true,
      ticketNumber: 'TKT-2026-00125',
      target: NotificationTarget.detailTiket,
    ),
    const AppNotificationItem(
      id: 'n2',
      title: 'Penugasan diperbarui',
      message: 'Konsultasi Anda telah direkomendasikan kepada Irban Keuangan.',
      timestamp: '03 Des 2026 • 09:24 WIB',
      unread: true,
      ticketNumber: 'TKT-2026-00125',
      target: NotificationTarget.rekomendasiIrban,
    ),
    const AppNotificationItem(
      id: 'n3',
      title: 'Tindak lanjut',
      message: 'Ada pembaruan pada tindak lanjut konsultasi Anda.',
      timestamp: '02 Des 2026 • 14:40 WIB',
      unread: false,
      ticketNumber: 'TKT-2026-00125',
      target: NotificationTarget.tindakLanjut,
    ),
  ];

  List<AppNotificationItem> get notifications =>
      List.unmodifiable(_notifications);

  int get unreadNotificationCount =>
      _notifications.where((n) => n.unread).length;

  void markAllNotificationsRead() {
    for (var i = 0; i < _notifications.length; i++) {
      if (_notifications[i].unread) {
        _notifications[i] = _notifications[i].copyWith(unread: false);
      }
    }
    notifyListeners();
  }

  void markNotificationRead(String id) {
    final idx = _notifications.indexWhere((n) => n.id == id);
    if (idx != -1 && _notifications[idx].unread) {
      _notifications[idx] = _notifications[idx].copyWith(unread: false);
      notifyListeners();
    }
  }

  final List<TeamMember> teamMembers = const [
    TeamMember(
      initials: 'SH',
      name: 'Drs. Slamet Hariyadi, M.Si',
      role: 'Inspektur Pembantu Wilayah I',
      badgeDomain: 'Bidang Keuangan & Aset',
      filterGroup: 'Irban',
      description:
          'Berwenang dalam pengawasan pengelolaan keuangan daerah, dana hibah, serta audit pertanggungjawaban anggaran.',
      primaryAvatar: true,
    ),
    TeamMember(
      initials: 'RN',
      name: 'Dra. Ratna Ningrum, M.M',
      role: 'Inspektur Pembantu Wilayah II',
      badgeDomain: 'Bidang Pemerintahan & Desa',
      filterGroup: 'Irban',
      description:
          'Menangani konsultasi tata kelola pemerintahan daerah, administrasi kecamatan, dan pengawasan dana desa.',
    ),
    TeamMember(
      initials: 'BW',
      name: 'Bambang Wijaya, S.H., M.H',
      role: 'Inspektur Pembantu Khusus',
      badgeDomain: 'Kepegawaian & Pengadaan',
      filterGroup: 'Tim Pemeriksa',
      description:
          'Berwenang atas pengawasan disiplin ASN, pengadaan barang dan jasa, serta penanganan pengaduan khusus.',
    ),
  ];
}

class SarongScope extends InheritedNotifier<AppState> {
  const SarongScope({
    super.key,
    required AppState state,
    required super.child,
  }) : super(notifier: state);

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<SarongScope>();
    assert(scope != null, 'SarongScope tidak ditemukan di widget tree.');
    return scope!.notifier!;
  }
}
