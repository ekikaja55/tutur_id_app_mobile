import 'package:flutter/material.dart';
import 'package:tutur_id_app_mobile/core/constants/app_sizes.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Belajar Abjad",
            style: Theme.of(
              context,
            ).textTheme.headlineLarge, // Pakai Theme, bukan Constant
          ),
          AppSizes.gapV16, // Jarak antar teks dan deskripsi (16px)
          Text(
            "Mulai belajar bahasa isyarat dari dasar.",
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          AppSizes.gapV24, // Jarak antar deskripsi dan tombol (24px)
          // PrimaryButton(text: "Mulai", onPressed: () {}),
        ],
      ),
    );
  }
}
