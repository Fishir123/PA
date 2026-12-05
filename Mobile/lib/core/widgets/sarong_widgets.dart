import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

enum SarongAlertVariant { info, warning, success }

class SarongAlert extends StatelessWidget {
  final SarongAlertVariant variant;
  final String? title;
  final String message;
  final IconData? icon;
  final EdgeInsetsGeometry? padding;

  const SarongAlert({
    super.key,
    required this.variant,
    this.title,
    required this.message,
    this.icon,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final p = SarongPalette.of(context);
    late final Color bg;
    late final Color fg;
    late final Color border;
    late final IconData defaultIcon;

    switch (variant) {
      case SarongAlertVariant.info:
        bg = AppColors.infoContainer;
        fg = AppColors.onInfoContainer;
        border = p.outlineVariant;
        defaultIcon = Icons.info_outline_rounded;
      case SarongAlertVariant.warning:
        bg = AppColors.warningContainer;
        fg = AppColors.onWarningContainer;
        border = AppColors.warning.withValues(alpha: 0.3);
        defaultIcon = Icons.warning_amber_rounded;
      case SarongAlertVariant.success:
        bg = AppColors.successContainer;
        fg = AppColors.onSuccessContainer;
        border = AppColors.success.withValues(alpha: 0.3);
        defaultIcon = Icons.check_circle_outline_rounded;
    }

    return Container(
      padding: padding ?? const EdgeInsets.all(AppSpacing.gutterMd),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: AppSpacing.brMd,
        border: Border.all(color: border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(icon ?? defaultIcon, size: 20, color: fg),
          ),
          const SizedBox(width: AppSpacing.gutterMd),
          Expanded(
            child: title == null
                ? Text(
                    message,
                    style: AppTypography.bodyMd(color: fg),
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title!, style: AppTypography.labelLg(color: fg)),
                      const SizedBox(height: 4),
                      Text(message, style: AppTypography.bodySm(color: fg)),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

enum SarongBadgeVariant { waiting, process, success, error, secondary }

class SarongStatusBadge extends StatelessWidget {
  final String label;
  final SarongBadgeVariant variant;
  final bool showDot;
  final bool compact;

  const SarongStatusBadge({
    super.key,
    required this.label,
    required this.variant,
    this.showDot = true,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final p = SarongPalette.of(context);
    late final Color bg;
    late final Color fg;
    late final Color dot;

    switch (variant) {
      case SarongBadgeVariant.waiting:
        bg = AppColors.warningContainer;
        fg = AppColors.onWarningContainer;
        dot = AppColors.warning;
      case SarongBadgeVariant.process:
        bg = AppColors.infoContainer;
        fg = AppColors.onInfoContainer;
        dot = AppColors.info;
      case SarongBadgeVariant.success:
        bg = AppColors.successContainer;
        fg = AppColors.onSuccessContainer;
        dot = AppColors.success;
      case SarongBadgeVariant.error:
        bg = p.errorContainer;
        fg = p.onErrorContainer;
        dot = p.error;
      case SarongBadgeVariant.secondary:
        bg = p.secondaryContainer;
        fg = p.onSecondaryContainer;
        dot = p.primary;
    }

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 10,
        vertical: compact ? 3 : 4,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: AppSpacing.brFull,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showDot) ...[
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: dot,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: compact
                  ? AppTypography.labelSm(color: fg)
                  : AppTypography.labelMd(color: fg),
            ),
          ),
        ],
      ),
    );
  }
}

enum SarongButtonVariant {
  primary,
  secondary,
  outline,
  danger,
  dangerSoft,
  surfaceOnPrimary,
}

class SarongButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final SarongButtonVariant variant;
  final IconData? leadingIcon;
  final IconData? trailingIcon;
  final bool fullWidth;
  final bool compact;

  const SarongButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = SarongButtonVariant.primary,
    this.leadingIcon,
    this.trailingIcon,
    this.fullWidth = true,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final p = SarongPalette.of(context);
    final isDisabled = onPressed == null;

    Color bg;
    Color fg;
    BorderSide side = BorderSide.none;

    if (isDisabled) {
      bg = p.surfaceContainerHigh;
      fg = p.outline;
    } else {
      switch (variant) {
        case SarongButtonVariant.primary:
          bg = p.primary;
          fg = p.onPrimary;
        case SarongButtonVariant.secondary:
          bg = p.secondaryContainer;
          fg = p.onSecondaryContainer;
        case SarongButtonVariant.outline:
          bg = p.surfaceContainerLowest;
          fg = p.primary;
          side = BorderSide(color: p.outlineVariant);
        case SarongButtonVariant.danger:
          bg = p.error;
          fg = p.onError;
        case SarongButtonVariant.dangerSoft:
          bg = p.errorContainer;
          fg = p.onErrorContainer;
        case SarongButtonVariant.surfaceOnPrimary:
          bg = AppColors.lightSurfaceContainerLowest;
          fg = AppColors.lightPrimary;
      }
    }

    final textStyle = compact
        ? AppTypography.labelMd(color: fg)
        : AppTypography.labelLg(color: fg);

    final child = Material(
      color: bg,
      shape: RoundedRectangleBorder(
        borderRadius: AppSpacing.brDefault,
        side: side,
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onPressed,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.gutterLg,
            vertical: compact ? AppSpacing.gutterSm : AppSpacing.gutterMd,
          ),
          child: Row(
            mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (leadingIcon != null) ...[
                Icon(leadingIcon, size: 18, color: fg),
                const SizedBox(width: AppSpacing.gutterSm),
              ],
              Flexible(
                child: Text(
                  label,
                  style: textStyle,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (trailingIcon != null) ...[
                const SizedBox(width: AppSpacing.gutterSm),
                Icon(trailingIcon, size: 18, color: fg),
              ],
            ],
          ),
        ),
      ),
    );

    return fullWidth ? SizedBox(width: double.infinity, child: child) : child;
  }
}

class SarongIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final String? tooltip;
  final Color? backgroundColor;
  final Color? iconColor;
  final bool showUnreadDot;

  const SarongIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.tooltip,
    this.backgroundColor,
    this.iconColor,
    this.showUnreadDot = false,
  });

  @override
  Widget build(BuildContext context) {
    final p = SarongPalette.of(context);
    final bg = backgroundColor ?? p.surfaceContainerLow;
    final fg = iconColor ?? p.onSurface;

    Widget button = Material(
      color: bg,
      shape: const CircleBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          width: 40,
          height: 40,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(icon, size: 20, color: fg),
              if (showUnreadDot)
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: p.error,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );

    if (tooltip != null) {
      button = Tooltip(message: tooltip!, child: button);
    }
    return button;
  }
}

class SarongCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final Color? borderColor;
  final double borderWidth;
  final BorderRadius? borderRadius;

  const SarongCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
    this.backgroundColor,
    this.borderColor,
    this.borderWidth = 1.0,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final p = SarongPalette.of(context);
    final radius = borderRadius ?? AppSpacing.brMd;

    return Material(
      color: backgroundColor ?? p.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(
          color: borderColor ?? p.outlineVariant,
          width: borderWidth,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: padding ?? const EdgeInsets.all(AppSpacing.gutterLg),
          child: child,
        ),
      ),
    );
  }
}

class SarongHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final bool monoTitle;
  final bool monoSubtitle;
  final VoidCallback? onBack;
  final Widget? trailing;
  final bool navyAdminStyle;

  const SarongHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.monoTitle = false,
    this.monoSubtitle = false,
    this.onBack,
    this.trailing,
    this.navyAdminStyle = false,
  });

  @override
  Widget build(BuildContext context) {
    final p = SarongPalette.of(context);
    final bg =
        navyAdminStyle ? AppColors.lightPrimary : p.surfaceContainerLowest;
    final fg = navyAdminStyle ? AppColors.lightOnPrimary : p.onSurface;
    final subFg = navyAdminStyle
        ? AppColors.lightOnPrimary.withValues(alpha: 0.8)
        : p.onSurfaceVariant;

    return Container(
      decoration: BoxDecoration(
        color: bg,
        border: navyAdminStyle
            ? null
            : Border(bottom: BorderSide(color: p.outlineVariant)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.pageMargin,
            vertical: AppSpacing.gutterMd,
          ),
          child: Row(
            children: [
              if (onBack != null) ...[
                SarongIconButton(
                  icon: Icons.arrow_back_rounded,
                  onTap: onBack!,
                  tooltip: 'Kembali',
                  backgroundColor: navyAdminStyle
                      ? AppColors.lightPrimaryContainer
                      : p.surfaceContainerLow,
                  iconColor: fg,
                ),
                const SizedBox(width: AppSpacing.gutterMd),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (navyAdminStyle && subtitle != null) ...[
                      Text(
                        subtitle!,
                        style: AppTypography.labelSm(color: subFg),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                    ],
                    Text(
                      title,
                      style: monoTitle
                          ? AppTypography.monoTitle(
                              color: navyAdminStyle ? fg : p.primary,
                            )
                          : AppTypography.titleLg(color: fg),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (!navyAdminStyle && subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle!,
                        style: monoSubtitle
                            ? AppTypography.monoSm(color: subFg)
                            : AppTypography.bodySm(color: subFg),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
              ),
              if (trailing != null) ...[
                const SizedBox(width: AppSpacing.gutterSm),
                trailing!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class SarongLabeledField extends StatelessWidget {
  final String label;
  final Widget child;

  const SarongLabeledField({
    super.key,
    required this.label,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final p = SarongPalette.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTypography.labelMd(color: p.onSurface)),
        const SizedBox(height: 6),
        child,
      ],
    );
  }
}

class SarongBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const SarongBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const _items = [
    (label: 'Beranda', icon: Icons.home_outlined, activeIcon: Icons.home_rounded),
    (label: 'Konsultasi', icon: Icons.forum_outlined, activeIcon: Icons.forum_rounded),
    (
      label: 'Tiket',
      icon: Icons.confirmation_number_outlined,
      activeIcon: Icons.confirmation_number_rounded,
    ),
    (label: 'Riwayat', icon: Icons.history_rounded, activeIcon: Icons.history_rounded),
    (label: 'Profil', icon: Icons.person_outline_rounded, activeIcon: Icons.person_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    final p = SarongPalette.of(context);
    return Container(
      decoration: BoxDecoration(
        color: p.surfaceContainerLowest,
        border: Border(top: BorderSide(color: p.outlineVariant)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.gutterSm,
            vertical: AppSpacing.gutterSm,
          ),
          child: Row(
            children: List.generate(_items.length, (i) {
              final item = _items[i];
              final selected = i == currentIndex;
              final color = selected ? p.primary : p.onSurfaceVariant;
              return Expanded(
                child: InkWell(
                  borderRadius: AppSpacing.brSm,
                  onTap: () => onTap(i),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          selected ? item.activeIcon : item.icon,
                          size: 22,
                          color: color,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.label,
                          style: AppTypography.labelSm(color: color),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
