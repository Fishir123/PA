import 'dart:async';
import 'package:flutter/material.dart';
import '../core/app_routes.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';

class SplashScreen extends StatefulWidget {
  final bool autoNavigate;

  const SplashScreen({super.key, this.autoNavigate = true});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    if (widget.autoNavigate) {
      _timer = Timer(const Duration(milliseconds: 2200), _goToLogin);
    }
  }

  void _goToLogin() {
    if (!mounted) return;
    Navigator.of(context).pushReplacementNamed(AppRoutes.login);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightPrimary,
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _goToLogin,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.pageMargin,
              vertical: AppSpacing.gutterXl,
            ),
            child: SizedBox(
              width: double.infinity,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(height: 32),
                  // Brand Identity Center
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 96,
                        height: 96,
                        decoration: BoxDecoration(
                          color: AppColors.lightSurfaceContainerLowest,
                          borderRadius: AppSpacing.brXl,
                          border: Border.all(
                            color: AppColors.lightOnPrimary
                                .withValues(alpha: 0.2),
                            width: 2,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.assured_workload_rounded,
                          size: 48,
                          color: AppColors.lightPrimary,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.gutterXl),
                      Text(
                        'SARONG ANKER',
                        textAlign: TextAlign.center,
                        style: AppTypography.displayLgMobile(
                          color: AppColors.lightOnPrimary,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.gutterSm),
                      Text(
                        'Sarana Konsultasi Online',
                        textAlign: TextAlign.center,
                        style: AppTypography.titleMd(
                          color: AppColors.lightOnPrimary
                              .withValues(alpha: 0.9),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.gutterSm),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 280),
                        child: Text(
                          'Inspektorat Daerah Kabupaten Pamekasan',
                          textAlign: TextAlign.center,
                          style: AppTypography.bodyMd(
                            color: AppColors.lightOnPrimary
                                .withValues(alpha: 0.8),
                          ),
                        ),
                      ),
                    ],
                  ),
                  // Official Footer
                  Padding(
                    padding:
                        const EdgeInsets.only(bottom: AppSpacing.gutterMd),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 32,
                          height: 4,
                          decoration: BoxDecoration(
                            color: AppColors.lightOnPrimary
                                .withValues(alpha: 0.3),
                            borderRadius: AppSpacing.brFull,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.gutterSm),
                        Text(
                          'Pemerintah Kabupaten Pamekasan',
                          textAlign: TextAlign.center,
                          style: AppTypography.labelSm(
                            color: AppColors.lightOnPrimary
                                .withValues(alpha: 0.8),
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
      ),
    );
  }
}
