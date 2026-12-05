import 'package:flutter/material.dart';
import '../core/app_routes.dart';
import '../core/widgets/sarong_widgets.dart';
import 'beranda_screen.dart';
import 'profil_pengguna_screen.dart';
import 'riwayat_konsultasi_screen.dart';

class MainShell extends StatefulWidget {
  final int initialTab;

  const MainShell({super.key, this.initialTab = 0});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialTab;
  }

  void _handleNavTap(int index) {
    if (index == 1) {
      Navigator.of(context).pushNamed(AppRoutes.ajukanKonsultasi);
      return;
    }
    if (index == 2) {
      Navigator.of(context).pushNamed(AppRoutes.detailTiket);
      return;
    }
    setState(() {
      _selectedIndex = index;
    });
  }

  void _switchTab(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget body;
    switch (_selectedIndex) {
      case 3:
        body = const RiwayatKonsultasiBody();
      case 4:
        body = ProfilPenggunaBody(
          onOpenRiwayat: () => _switchTab(3),
        );
      case 0:
      default:
        body = BerandaBody(
          onOpenRiwayat: () => _switchTab(3),
          onOpenProfil: () => _switchTab(4),
        );
    }

    return Scaffold(
      body: body,
      bottomNavigationBar: SarongBottomNav(
        currentIndex: _selectedIndex,
        onTap: _handleNavTap,
      ),
    );
  }
}
