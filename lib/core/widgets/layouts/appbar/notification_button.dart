import 'package:flutter/material.dart';
import 'package:tutur_id_app_mobile/core/constants/app_sizes.dart';
import 'package:tutur_id_app_mobile/core/theme/app_theme.dart';

class NotificationButton extends StatelessWidget {
  final ColorScheme colorScheme;
  const NotificationButton({super.key, required this.colorScheme});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        IconButton(
          onPressed: () {
            // TODO: navigasi ke halaman notifikasi
          },
          icon: Icon(
            Icons.notifications_none_rounded,
            color: colorScheme.onSurface,
            size: 24,
          ),
          style: IconButton.styleFrom(
            backgroundColor: colorScheme.surfaceContainerHighest.withValues(
              alpha: 0.5,
            ),
            shape: RoundedRectangleBorder(borderRadius: AppSizes.radius12),
          ),
        ),
        Positioned(
          right: 6,
          top: 6,
          child: Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              color: AppTheme.colorError,
              shape: BoxShape.circle,
              border: Border.all(color: colorScheme.surface, width: 1.5),
            ),
            child: const Center(
              child: Text(
                '3',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                  height: 1,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
