import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tutur_id_app_mobile/core/logic/theme_provider.dart';
import 'package:tutur_id_app_mobile/core/theme/app_theme.dart';
import 'package:tutur_id_app_mobile/core/widgets/layout/main_wrapper.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return MaterialApp(
      title: 'Tutur.id',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeProvider.themeMode,
      home: const MainWrapper(),
    );
  }
}
