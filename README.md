# tutur_id_app_mobile

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

//widget
https://github.com/ales-dev-studio/flutter_ui_challenges/blob/main/lib/widgets/demo_widgets/carousel_view_demo.dart

// chart
https://pub.dev/packages/fl_chart

lib/
├── core/ # Sesuatu yang dipakai di SELURUH aplikasi
│ ├── constants/ # App constants, strings, endpoint
│ ├── theme/ # App theme (Shadcn/Material config)
│ ├── widgets/ # Reusable widgets (Loading, Button custom)
│ └── utils/ # Extension, Formatters, Logger
│
├── features/ # TEMPAT UTAMA FITUR KAMU
│ ├── auth/ # Fitur Login & Register
│ │ ├── data/ # Firebase Auth logic
│ │ ├── logic/ # AuthStore / Controller
│ │ └── ui/ # LoginScreen, RegisterScreen
│ │
│ ├── profile/ # Fitur Profile (yang kita bahas tadi)
│ │ ├── data/ # UserStore, Firestore Service
│ │ ├── logic/ # ProfileController
│ │ ├── models/ # UserModel.dart
│ │ └── ui/ # ProfileScreen, CompleteProfileBottomSheet
│ │
│ ├── hand_sign/ # Fitur Deteksi Isyarat (MediaPipe/TFLite)
│ │ ├── data/ # Model loader, Camera service
│ │ └── ui/ # CameraPreviewScreen
│ │
│ └── home/ # Halaman utama & Navigation
│
├── main.dart # Entry point
└── app.dart # MaterialApp / ShadApp config

Untuk **Tutur.id**, karena ini adalah aplikasi pembelajaran interaktif (apalagi bahasa isyarat yang butuh fokus visual tinggi ke gerakan tangan/video), kita butuh palet warna yang **"Trustworthy"** (Terpercaya) tapi tetap **"Fresh"**.

Warna **Indigo/Violet** adalah pilihan terbaik karena secara psikologi melambangkan kecerdasan dan kreativitas, serta sangat kontras dengan warna kulit manusia (penting untuk fitur deteksi bahasa isyaratmu).

Berikut adalah rekomendasi palet warna Material 3 yang seimbang:

---

### 1. Rekomendasi Seed Color

Gunakan warna ini sebagai jangkar di `ColorScheme.fromSeed`:

- **Primary Color:** `#6366F1` (Indigo Modern)
- **Secondary Color:** `#F43F5E` (Rose/Pink untuk aksen interaktif/tombol penting)

---

### 2. Tabel Palet Warna (Light & Dark)

| Unsur UI          | **Tema Terang (Light)**      | **Tema Gelap (Dark)**     | Alasan                                                                       |
| :---------------- | :--------------------------- | :------------------------ | :--------------------------------------------------------------------------- |
| **Background**    | `#F8FAFC` (Slate Very Light) | `#0F172A` (Slate Deep)    | Tidak putih pekat/hitam pekat agar mata tidak cepat lelah saat belajar lama. |
| **Surface/Card**  | `#FFFFFF` (Putih Bersih)     | `#1E293B` (Slate Medium)  | Memberikan efek kedalaman (depth) yang elegan.                               |
| **Primary Text**  | `#1E293B` (Slate Dark)       | `#F1F5F9` (Slate Light)   | Kontras tinggi untuk keterbacaan materi teks.                                |
| **Accent/Action** | `#6366F1` (Indigo)           | `#818CF8` (Indigo Light)  | Warna instruksional yang "catchy" tapi tetap profesional.                    |
| **Success/Valid** | `#10B981` (Emerald)          | `#34D399` (Emerald Light) | Untuk indikator kalau gerakan isyarat user **benar**.                        |

---

### 3. Implementasi di `AppTheme`

Agar hasilnya maksimal, masukkan kode hex tersebut ke dalam `ColorScheme` manual atau biarkan `fromSeed` bekerja dengan sedikit penyesuaian:

```dart
// lib/core/theme/app_theme.dart

static ThemeData get light {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF6366F1), // Indigo
      primary: const Color(0xFF6366F1),
      surface: const Color(0xFFF8FAFC), // Background agak kebiruan dikit
      brightness: Brightness.light,
    ),
    // Font yang sangat nyaman untuk aplikasi edukasi
    textTheme: GoogleFonts.plusJakartaSansTextTheme(),
    cardTheme: CardTheme(
      color: Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
  );
}

static ThemeData get dark {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF6366F1),
      brightness: Brightness.dark,
      surface: const Color(0xFF0F172A), // Biru gelap, bukan hitam
    ),
    textTheme: GoogleFonts.plusJakartaSansTextTheme(
      ThemeData.dark().textTheme,
    ),
  );
}
```

---

### 4. Tips Visual Khusus Tutur.id:

1.  **Gunakan Warna Sekunder untuk "Gamifikasi":** Untuk tombol "Mulai Belajar" atau "Cek Hasil", gunakan warna **Rose/Pink** tadi agar user tertarik untuk mengeklik.
2.  **Kenyamanan Deteksi Kamera:** Saat layar menampilkan kamera (untuk deteksi MediaPipe), pastikan UI di sekitarnya menggunakan warna **Dark** atau **Semi-Transparent Blur**. Ini membantu mata user fokus ke objek tangan tanpa teralihkan warna tombol yang terlalu terang.
3.  **Plus Jakarta Sans:** Saya sangat menyarankan font ini. Dia punya bentuk bulat yang bersahabat (friendly) tapi tetap terlihat sangat modern/startup.

**Gimana Kik? Warna Indigo-Slate ini menurutmu sudah cukup "cakep" belum buat aplikasi pembelajaran?** Kalau mau yang lebih ceria lagi, kita bisa geser seed-nya ke arah **Teal** atau **Cyan**!
