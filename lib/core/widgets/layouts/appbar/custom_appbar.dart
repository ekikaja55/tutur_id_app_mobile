import 'package:flutter/material.dart';
import 'package:tutur_id_app_mobile/core/constants/app_sizes.dart';
import 'package:tutur_id_app_mobile/core/widgets/layouts/appbar/notification_button.dart';
import 'package:tutur_id_app_mobile/core/widgets/layouts/appbar/streak_badge.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String? username;

  const CustomAppBar({super.key, required this.title, this.username = 'Ekik'});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AppBar(
      centerTitle: false,
      titleSpacing: AppSizes.p20,
      title: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Tutur.id',
                style: textTheme.bodyLarge?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  height: 1.2,
                ),
              ),
              Text(
                title,
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.primary,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ],
      ),
      actions: [
        StreakBadge(colorScheme: colorScheme),
        AppSizes.gapH4,
        NotificationButton(colorScheme: colorScheme),
        AppSizes.gapH8,
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + AppSizes.p8);
}
