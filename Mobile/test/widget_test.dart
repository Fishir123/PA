import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sarong_anker_mobile/core/app_routes.dart';
import 'package:sarong_anker_mobile/main.dart';

void main() {
  Future<void> pumpMobileRoute(
    WidgetTester tester,
    String route,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      SarongAnkerApp(
        key: ValueKey(route),
        initialRoute: route,
        splashAutoNavigate: false,
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('Seluruh 17 layar Stitch tampil bersih pada viewport 390x844',
      (WidgetTester tester) async {
    final routesAndExpectedText = <String, String>{
      AppRoutes.splash: 'SARONG ANKER',
      AppRoutes.login: 'Masuk ke SARONG ANKER',
      AppRoutes.home: 'Butuh Konsultasi?',
      AppRoutes.ajukanKonsultasi: 'Apa yang ingin Anda konsultasikan?',
      AppRoutes.konsultasiBerhasil: 'Konsultasi Berhasil Dikirim',
      AppRoutes.detailTiket: 'Detail Tiket Konsultasi',
      AppRoutes.rekomendasiIrban: 'Jejak Inferensi',
      AppRoutes.konflikAturan: 'Ditemukan Konflik Aturan',
      AppRoutes.fallbackAturan: 'Rekomendasi Belum Tersedia',
      AppRoutes.monitoringTindakLanjut: 'Tindakan yang Diperlukan',
      AppRoutes.adminVerifikasi: 'Panel Petugas / Admin',
      AppRoutes.profilTim: 'Tim Inspektorat',
      AppRoutes.kontakResmi: 'Kontak Resmi',
      AppRoutes.monitoringSla: 'Sisa Waktu Penyelesaian',
      AppRoutes.riwayat: 'Riwayat Konsultasi',
      AppRoutes.notifikasi: 'Notifikasi',
      AppRoutes.profil: 'Ahmad Fauzi, S.AP',
    };

    for (final entry in routesAndExpectedText.entries) {
      await pumpMobileRoute(tester, entry.key);
      expect(
        find.text(entry.value),
        findsWidgets,
        reason: 'Rute ${entry.key} harus menampilkan "${entry.value}"',
      );
    }
  });

  testWidgets('Alur 3 langkah Ajukan Konsultasi menerbitkan tiket baru',
      (WidgetTester tester) async {
    await pumpMobileRoute(tester, AppRoutes.ajukanKonsultasi);

    expect(find.text('Langkah 1 dari 3 • Pilih Kategori'), findsOneWidget);

    await tester.ensureVisible(find.text('Lanjut ke Detail Konsultasi'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Lanjut ke Detail Konsultasi'));
    await tester.pumpAndSettle();
    expect(find.text('Langkah 2 dari 3 • Detail Konsultasi'), findsOneWidget);

    await tester.ensureVisible(find.text('Lanjut'));
    await tester.tap(find.text('Lanjut'));
    await tester.pumpAndSettle();
    expect(find.text('Langkah 3 dari 3 • Konfirmasi'), findsOneWidget);

    await tester.ensureVisible(find.text('Kirim Konsultasi'));
    await tester.tap(find.text('Kirim Konsultasi'));
    await tester.pumpAndSettle();

    expect(find.text('Konsultasi Berhasil Dikirim'), findsOneWidget);
    expect(find.text('TKT-2026-00128'), findsOneWidget);
  });
}
