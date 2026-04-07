import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tutur_id_app_mobile/core/logic/theme_provider.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDark;

    return NavigationDrawer(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(28, 32, 16, 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Tutur.id Menu',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              IconButton(
                onPressed: () {
                  context.read<ThemeProvider>().toggleTheme();
                },
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 500),
                  transitionBuilder: (child, anim) => RotationTransition(
                    turns: anim,
                    child: FadeTransition(opacity: anim, child: child),
                  ),
                  // Ikon berubah tergantung kondisi isDark
                  child: Icon(
                    isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                    key: ValueKey(
                      isDark,
                    ), // Penting agar AnimatedSwitcher tahu ada perubahan
                    color: isDark ? Colors.orangeAccent : Colors.indigo,
                  ),
                ),
              ),
            ],
          ),
        ),
        const NavigationDrawerDestination(
          icon: Icon(Icons.settings_outlined),
          selectedIcon: Icon(Icons.settings),
          label: Text('Settings'),
        ),
        const NavigationDrawerDestination(
          icon: Icon(Icons.subscriptions_outlined),
          label: Text('Subscription'),
        ),
        const NavigationDrawerDestination(
          icon: Icon(Icons.feedback_outlined),
          label: Text('Send Feedback'),
        ),
        const NavigationDrawerDestination(
          icon: Icon(Icons.help_outline_rounded),
          label: Text('Help Center'),
        ),
        const Divider(indent: 28, endIndent: 28),
        Padding(
          padding: const EdgeInsets.fromLTRB(28, 16, 16, 10),
          child: TextButton.icon(
            onPressed: () => print("Logout"),
            icon: const Icon(Icons.logout, color: Colors.red),
            label: const Text("Logout", style: TextStyle(color: Colors.red)),
          ),
        ),
      ],
      onDestinationSelected: (index) {
        print("Drawer index $index diklik");
      },
    );
  }
}
