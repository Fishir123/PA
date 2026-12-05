import 'package:flutter/material.dart';
import '../core/app_routes.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';
import '../core/widgets/sarong_widgets.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController =
      TextEditingController(text: 'ahmad.fauzi@pamekasankab.go.id');
  final _passwordController = TextEditingController(text: '••••••••••••');
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() {
    Navigator.of(context).pushReplacementNamed(AppRoutes.home);
  }

  void _showForgotPasswordDialog() {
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
            Text(
              'Pemulihan Kata Sandi',
              style: AppTypography.headlineMd(color: p.onSurface),
            ),
            const SizedBox(height: AppSpacing.gutterSm),
            Text(
              'Tautan pengaturan ulang password akan dikirim ke email dinas (@pamekasankab.go.id) yang terdaftar.',
              style: AppTypography.bodyMd(color: p.onSurfaceVariant),
            ),
            const SizedBox(height: AppSpacing.gutterLg),
            SarongButton(
              label: 'Kirim Tautan Pemulihan',
              onPressed: () {
                Navigator.of(ctx).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Instruksi pemulihan telah dikirim ke email Anda.',
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showRegisterSheet() {
    final p = SarongPalette.of(context);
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Pendaftaran Akun Perangkat Daerah',
              style: AppTypography.headlineMd(color: p.onSurface),
            ),
            const SizedBox(height: AppSpacing.gutterSm),
            Text(
              'Gunakan NIP dan email resmi Pemerintah Kabupaten Pamekasan untuk aktivasi layanan SARONG ANKER.',
              style: AppTypography.bodyMd(color: p.onSurfaceVariant),
            ),
            const SizedBox(height: AppSpacing.gutterLg),
            const SarongAlert(
              variant: SarongAlertVariant.info,
              message:
                  'Aktivasi akun diverifikasi oleh Sekretariat Inspektorat pada jam kerja layanan.',
            ),
            const SizedBox(height: AppSpacing.gutterLg),
            SarongButton(
              label: 'Hubungi Kontak Resmi Inspektorat',
              variant: SarongButtonVariant.outline,
              onPressed: () {
                Navigator.of(ctx).pop();
                Navigator.of(context).pushNamed(AppRoutes.kontakResmi);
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

    return Scaffold(
      backgroundColor: p.surface,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.pageMargin,
                  vertical: AppSpacing.gutterXl,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SizedBox(height: AppSpacing.gutterSm),
                    // Main Centered Section
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Official Header
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: p.primary,
                            borderRadius: AppSpacing.brLg,
                          ),
                          alignment: Alignment.center,
                          child: Icon(
                            Icons.assured_workload_rounded,
                            size: 28,
                            color: p.onPrimary,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.gutterMd),
                        Text(
                          'Masuk ke SARONG ANKER',
                          style: AppTypography.headlineLg(color: p.onSurface),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Inspektorat Daerah Kabupaten Pamekasan',
                          style: AppTypography.bodyMd(
                            color: p.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.section),

                        // Login Card
                        SarongCard(
                          padding: const EdgeInsets.all(AppSpacing.gutterXl),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              SarongLabeledField(
                                label: 'Email atau Username',
                                child: TextField(
                                  controller: _emailController,
                                  keyboardType: TextInputType.emailAddress,
                                  style: AppTypography.bodyMd(
                                    color: p.onSurface,
                                  ),
                                  decoration: const InputDecoration(
                                    hintText: 'nama@pamekasankab.go.id',
                                  ),
                                ),
                              ),
                              const SizedBox(height: AppSpacing.gutterLg),
                              SarongLabeledField(
                                label: 'Password',
                                child: TextField(
                                  controller: _passwordController,
                                  obscureText: _obscurePassword,
                                  style: AppTypography.bodyMd(
                                    color: p.onSurface,
                                  ),
                                  decoration: InputDecoration(
                                    hintText: 'Masukkan password',
                                    suffixIcon: IconButton(
                                      onPressed: () {
                                        setState(() {
                                          _obscurePassword = !_obscurePassword;
                                        });
                                      },
                                      icon: Icon(
                                        _obscurePassword
                                            ? Icons.visibility_off_outlined
                                            : Icons.visibility_outlined,
                                        size: 18,
                                        color: p.outline,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Align(
                                alignment: Alignment.centerRight,
                                child: InkWell(
                                  onTap: _showForgotPasswordDialog,
                                  borderRadius: AppSpacing.brSm,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 4,
                                      vertical: 2,
                                    ),
                                    child: Text(
                                      'Lupa Password?',
                                      style: AppTypography.labelMd(
                                        color: p.primary,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: AppSpacing.gutterLg),
                              SarongButton(
                                label: 'Masuk',
                                onPressed: _handleLogin,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    // Register Footer
                    Padding(
                      padding: const EdgeInsets.only(top: AppSpacing.gutterMd),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Belum punya akun?',
                            style: AppTypography.bodyMd(
                              color: p.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(width: 4),
                          InkWell(
                            onTap: _showRegisterSheet,
                            borderRadius: AppSpacing.brSm,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 2,
                              ),
                              child: Text(
                                'Daftar',
                                style: AppTypography.labelLg(color: p.primary),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
