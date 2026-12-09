import 'package:flutter/material.dart';
import 'package:slidemix/colors.dart';
import 'package:slidemix/extensions/device.dart';

/// Wraps a screen [child] and renders [actions] in the iPhone Duo right
/// vertical panel when that panel is present.
class DuoPanelScaffold extends StatelessWidget {
  final Widget child;
  final Widget? topAction;
  final List<Widget> actions;

  const DuoPanelScaffold({
    super.key,
    required this.child,
    this.topAction,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final panelWidth = context.duoRightPanelWidth;
    if (panelWidth <= 0 || (topAction == null && actions.isEmpty)) {
      return child;
    }

    return Stack(
      children: [
        child,
        Positioned(
          top: 0,
          right: 0,
          bottom: 0,
          width: panelWidth,
          child: Material(
            type: MaterialType.transparency,
            child: SafeArea(
              left: false,
              right: false,
              child: Padding(
                padding: const EdgeInsets.only(top: 140, bottom: 24, right: 12),
                child: Column(
                  children: [
                    if (topAction != null) topAction!,
                    const Spacer(),
                    for (int i = 0; i < actions.length; i++) ...[
                      if (i > 0) const SizedBox(height: 16),
                      actions[i],
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Compact vertical action button styled for the Duo right panel.
class DuoPanelButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  final bool isEnabled;
  final VoidCallback? onPressedButDisabled;
  final Color? iconColor;
  final Color? labelColor;
  final Color? backgroundColor;

  const DuoPanelButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
    this.isEnabled = true,
    this.onPressedButDisabled,
    this.iconColor,
    this.labelColor,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveIconColor = isEnabled
        ? (iconColor ?? AppColors.secondary)
        : AppColors.disabled;
    final effectiveLabelColor = isEnabled
        ? (labelColor ?? AppColors.secondary)
        : AppColors.disabled;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: InkWell(
        onTap: () {
          if (isEnabled) {
            onPressed();
          } else {
            onPressedButDisabled?.call();
          }
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
          decoration: BoxDecoration(
            color: backgroundColor ?? Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 24, color: effectiveIconColor),
              const SizedBox(height: 4),
              Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                  color: effectiveLabelColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
