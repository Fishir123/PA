import 'package:flutter/material.dart';
import 'core/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'data/app_state.dart';
import 'screens/admin_verifikasi_screen.dart';
import 'screens/ajukan_konsultasi_screen.dart';
import 'screens/detail_tiket_screen.dart';
import 'screens/fallback_aturan_screen.dart';
import 'screens/konflik_aturan_screen.dart';
import 'screens/konsultasi_berhasil_screen.dart';
import 'screens/kontak_resmi_screen.dart';
import 'screens/login_screen.dart';
import 'screens/main_shell.dart';
import 'screens/monitoring_sla_screen.dart';
import 'screens/monitoring_tindak_lanjut_screen.dart';
import 'screens/notifikasi_screen.dart';
import 'screens/profil_pengguna_screen.dart';
import 'screens/profil_tim_screen.dart';
import 'screens/rekomendasi_irban_screen.dart';
import 'screens/riwayat_konsultasi_screen.dart';
import 'screens/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(SarongAnkerApp());
}

class SarongAnkerApp extends StatefulWidget {
  final AppState? initialState;
  final String initialRoute;
  final bool splashAutoNavigate;

  const SarongAnkerApp({
    super.key,
    this.initialState,
    this.initialRoute = AppRoutes.splash,
    this.splashAutoNavigate = true,
  });

  @override
  State<SarongAnkerApp> createState() => _SarongAnkerAppState();
}

class _SarongAnkerAppState extends State<SarongAnkerApp> {
  late final AppState _state;

  @override
  void initState() {
    super.initState();
    _state = widget.initialState ?? AppState();
  }

  @override
  Widget build(BuildContext context) {
    return SarongScope(
      state: _state,
      child: AnimatedBuilder(
        animation: _state,
        builder: (context, _) {
          return MaterialApp(
            title: 'SARONG ANKER — Inspektorat Kab. Pamekasan',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: _state.themeMode,
            initialRoute: widget.initialRoute,
            builder: (context, child) {
              return MobileViewportFrame(
                child: child ?? const SizedBox.shrink(),
              );
            },
            onGenerateRoute: (settings) {
              final argTicket = settings.arguments is String
                  ? settings.arguments as String
                  : null;

              Widget page;
              switch (settings.name) {
                case AppRoutes.splash:
                  page = SplashScreen(
                    autoNavigate: widget.splashAutoNavigate,
                  );
                case AppRoutes.login:
                  page = const LoginScreen();
                case AppRoutes.home:
                  page = const MainShell();
                case AppRoutes.ajukanKonsultasi:
                  page = const AjukanKonsultasiScreen();
                case AppRoutes.konsultasiBerhasil:
                  page = KonsultasiBerhasilScreen(ticketNumber: argTicket);
                case AppRoutes.detailTiket:
                  page = DetailTiketScreen(ticketNumber: argTicket);
                case AppRoutes.rekomendasiIrban:
                  page = RekomendasiIrbanScreen(ticketNumber: argTicket);
                case AppRoutes.konflikAturan:
                  page = KonflikAturanScreen(ticketNumber: argTicket);
                case AppRoutes.fallbackAturan:
                  page = FallbackAturanScreen(ticketNumber: argTicket);
                case AppRoutes.monitoringTindakLanjut:
                  page = MonitoringTindakLanjutScreen(ticketNumber: argTicket);
                case AppRoutes.adminVerifikasi:
                  page = AdminVerifikasiScreen(ticketNumber: argTicket);
                case AppRoutes.profilTim:
                  page = const ProfilTimScreen();
                case AppRoutes.kontakResmi:
                  page = const KontakResmiScreen();
                case AppRoutes.monitoringSla:
                  page = MonitoringSlaScreen(ticketNumber: argTicket);
                case AppRoutes.riwayat:
                  page = const RiwayatKonsultasiScreen();
                case AppRoutes.notifikasi:
                  page = const NotifikasiScreen();
                case AppRoutes.profil:
                  page = const ProfilPenggunaScreen();
                default:
                  page = const MainShell();
              }

              return MaterialPageRoute<void>(
                settings: settings,
                builder: (_) => page,
              );
            },
          );
        },
      ),
    );
  }
}
