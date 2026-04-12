import 'package:flutter/material.dart';
import 'package:tutur_id_app_mobile/features/homepage/ui/homepage.dart';

class AppCommons {
  static String appLogoLight = "assets/logos/logo_light.svg";
  static String appLogoDark = "assets/logos/logo_dark.svg";

  static const List<Widget> pages = [
    Homepage(),
    Center(child: Text('Halaman Kursus')),
    Center(child: Text('Halaman Peringkat')),
    Center(child: Text('Halaman Profil')),
  ];

  static const List<String> titles = [
    'Home',
    'Course',
    'Leaderboard',
    'Profile',
  ];
}
