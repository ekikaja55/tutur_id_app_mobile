import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tutur_id_app_mobile/core/logic/theme_provider.dart';
import 'package:tutur_id_app_mobile/core/constants/app_sizes.dart';
import 'package:tutur_id_app_mobile/core/widgets/layouts/drawer/theme_toggle_button.dart';
import 'package:tutur_id_app_mobile/core/constants/app_commons.dart';

class HeaderDrawer extends StatelessWidget {
  final bool isDark;
  final ColorScheme colorScheme;
  final TextTheme textTheme;
  final ThemeProvider themeProvider;

  const HeaderDrawer({
    super.key,
    required this.isDark,
    required this.colorScheme,
    required this.textTheme,
    required this.themeProvider,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSizes.p20,
        AppSizes.p24,
        AppSizes.p16,
        AppSizes.p20,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            colorScheme.primaryContainer,
            colorScheme.secondaryContainer,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(AppSizes.p32 - 4),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Brand row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: colorScheme.primary,
                      borderRadius: AppSizes.radius12,
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        isDark
                            ? AppCommons.appLogoDark
                            : AppCommons.appLogoLight,
                      ),
                    ),
                  ),
                  AppSizes.gapH8,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Tutur.id',
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: colorScheme.onPrimaryContainer,
                        ),
                      ),
                      Text(
                        'Belajar Bisindo',
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.onPrimaryContainer.withValues(
                            alpha: 0.7,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              ThemeToggleButton(
                isDark: isDark,
                colorScheme: colorScheme,
                onTap: () => themeProvider.toggleTheme(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
