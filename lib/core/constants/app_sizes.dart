import 'package:flutter/material.dart';

class AppSizes {
  // Padding & Margin Dasar
  static const double p4 = 4.0;
  static const double p8 = 8.0;
  static const double p12 = 12.0;
  static const double p16 = 16.0;
  static const double p20 = 20.0;
  static const double p24 = 24.0;
  static const double p32 = 32.0;

  // Vertical Gaps
  static const gapV4 = SizedBox(height: p4);
  static const gapV8 = SizedBox(height: p8);
  static const gapV12 = SizedBox(height: p12);
  static const gapV16 = SizedBox(height: p16);
  static const gapV24 = SizedBox(height: p24);
  static const gapV32 = SizedBox(height: p32);

  // Horizontal Gaps
  static const gapH4 = SizedBox(width: p4);
  static const gapH8 = SizedBox(width: p8);
  static const gapH12 = SizedBox(width: p12);
  static const gapH16 = SizedBox(width: p16);
  static const gapH24 = SizedBox(width: p24);

  // Border Radius
  static final radius8 = BorderRadius.circular(8);
  static final radius12 = BorderRadius.circular(12);
  static final radius16 = BorderRadius.circular(16);
  static final radius20 = BorderRadius.circular(20);
  static final radiusMax = BorderRadius.circular(99); // Untuk tombol lonjong
}
