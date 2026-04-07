Siap, Kik! Ini adalah daftar **"Battle-Ready Widgets"** untuk **Tutur.id**. Struktur ini dirancang agar kodingan fitur kamu (Auth, Profile, Learning) tetap bersih dan hanya fokus ke logika bisnis, sementara urusan tampilan "disedot" ke dalam `core/widgets`.

Berikut adalah daftar lengkap beserta deskripsi dan parameter kuncinya:

---

### 1. Struktur Direktori `lib/core/widgets/`

Kelompokkan berdasarkan fungsinya agar kamu tidak pusing mencari file saat revisi TA:

```text
lib/core/widgets/
├── buttons/
│   ├── primary_button.dart
│   └── social_button.dart
├── inputs/
│   ├── primary_text_field.dart
│   └── search_bar_home.dart
├── layout/
│   ├── main_wrapper.dart       # (WidgetTree kamu)
│   ├── section_header.dart
│   └── custom_appbar.dart
├── cards/
│   ├── hero_carousel.dart
│   ├── category_item.dart
│   └── learning_progress_card.dart
├── feedback/
│   ├── custom_shimmer.dart
│   └── empty_state.dart
└── camera/
    └── camera_guide_overlay.dart
```

---

### Daftar Widget & Deskripsi Detail

#### A. Kelompok Buttons

- **`PrimaryButton`**: Tombol utama aplikasi (Login, Simpan, Mulai).
  - _Params:_ `text`, `onPressed`, `isLoading` (jika true, tampilkan `SizedBox` berisi `CircularProgressIndicator`), `icon`.
  - _Style:_ Menggunakan `ElevatedButton`.
- **`SocialButton`**: Khusus Google Sign-In.
  - _Params:_ `onPressed`, `isLoading`.
  - _Style:_ `OutlinedButton` dengan logo Google di kiri.

#### B. Kelompok Inputs

- **`PrimaryTextField`**: Input teks yang seragam (Email, Password, Nama).
  - _Params:_ `controller`, `hintText`, `isPassword` (toggle `obscureText`), `prefixIcon`, `validator`.
  - _Style:_ `Filled` dengan warna `surfaceContainer` (abu-abu sangat muda).
- **`HomeSearchBar`**: Bar pencarian di bagian atas Landing.
  - _Params:_ `onChanged`, `onTap`.
  - _Style:_ Mirip Google Search, sangat bulat (StadiumBorder) dan tanpa border luar.

#### C. Kelompok Layout & Headers

- **`SectionHeader`**: Judul untuk setiap blok di Home.
  - _Params:_ `title`, `onViewAllTap`.
  - _Style:_ Teks Bold di kiri, dan teks "Lihat Semua" (kecil) di kanan.
- **`CustomAppbar`**: Header konsisten.
  - _Params:_ `title`, `actions`, `showBackButton`.
  - _Style:_ `AppBar` dengan `elevation: 0` dan font yang sesuai tema.

#### D. Kelompok Cards (The "Eye-Catchers")

- **`HeroCarousel`**: Slider promo atau tips di bagian atas Home.
  - _Params:_ `itemList` (List gambar/teks), `onTap`.
  - _Style:_ Menggunakan `PageView` dengan animasi transisi halus.
- **`CategoryItem`**: Tombol kategori (Abjad, Angka, Sapaan).
  - _Params:_ `label`, `iconPath`, `color`.
  - _Style:_ Kotak bulat dengan warna pastel dan ikon di tengah.
- **`LearningProgressCard`**: Menampilkan progres belajar terakhir user.
  - _Params:_ `title`, `percentage` (0.0 - 1.0), `lastChapter`.
  - _Style:_ Card dengan `LinearProgressIndicator` di bawahnya.

#### E. Kelompok Feedback & UX

- **`CustomShimmer`**: Efek loading "berbayang".
  - _Params:_ `width`, `height`, `shape`.
  - _Fungsi:_ Menunggu data Firebase muncul.
- **`EmptyState`**: Tampilan kalau data kosong.
  - _Params:_ `message`, `illustrationPath`.

#### F. Kelompok Fitur Khusus (Learning)

- **`CameraGuideOverlay`**: Bingkai panduan tangan.
  - _Params:_ `isDetected` (berubah warna jadi hijau kalau MediaPipe mendeteksi tangan).
  - _Style:_ Garis putus-putus transparan berbentuk kotak/lingkaran di tengah layar kamera.

---

### Tips Implementasi untuk Ekik:

1.  **Gunakan `Theme.of(context)`**: Di dalam widget kustom ini, jangan masukkan warna manual lagi. Gunakan `Theme.of(context).colorScheme.primary` dsb, supaya saat user pindah ke **Dark Mode**, widget kustom kamu otomatis ikut berubah warnanya.
2.  **Constructor yang Fleksibel**: Pastikan semua widget kustom kamu punya parameter yang bisa di-kustom (misal: `width` atau `margin`), supaya bisa dipakai di banyak tempat dengan ukuran berbeda.

**Gimana Kik? List-nya sudah cukup lengkap untuk bekal "perang" koding TA-mu?** Kalau oke, kita bisa mulai bikin kode untuk `PrimaryButton` atau `HeroCarousel` sebagai langkah pertama!

Berdasarkan **Use Case Diagram** yang kamu kasih, aplikasi kamu ini punya ekosistem yang cukup kompleks (ada belajar, latihan AI, ranking, dan langganan). Agar user nggak pusing, kita harus bagi navigasinya dengan prinsip **"Fitur Utama di Bawah, Fitur Pendukung di Samping/Atas"**.

Berikut adalah usulan struktur navigasi yang paling pas dan profesional untuk **Tutur.id**:

---

### 1. Bottom Navigation Bar (Menu Utama)

Gunakan 4 menu utama agar tidak terlalu sesak, tapi mencakup semua kebutuhan belajar user:

1.  **Home (Beranda)**:
    - Isi: Banner promo/tips, Kategori Modul (Abjad, Angka), dan Progres Belajar terakhir.
2.  **Learning/Course (Katalog)**:
    - Isi: Daftar semua modul belajar dan akses ke **Latihan AI Kamera**.
3.  **Leaderboard (Peringkat)**:
    - Isi: Tampilan **Weekly Leaderboard** (Top 10 user minggu ini).
4.  **Profile (Akun)**:
    - Isi: Foto profil, bio singkat, statistik belajar, dan tombol **Upgrade Subscription**.

---

### 2. Custom App Bar (Informasi Cepat)

Jangan buat App Bar yang kaku. Di Material 3, App Bar bisa dinamis:

- **Sisi Kiri**: Nama aplikasi "Tutur.id" atau "Halo, Ekik!" (Personalized).
- **Sisi Kanan**:
  - **Icon Notification**: Untuk fitur **Pusat Notifikasi**.
  - **Coin/Streak Counter**: (Opsional) Menunjukkan berapa hari user sudah belajar berturut-turut (biar makin semangat).

---

### 3. Hamburger Menu (Drawer): Perlu Gak?

**Saran saya: PERLU.** Tapi fungsinya bukan untuk navigasi utama, melainkan untuk **Fitur Pengaturan & Support**.

**Isi Hamburger Menu (Drawer):**

- **Settings**: Ubah tema (Dark/Light), ganti password.
- **Subscription**: Detail paket langganan (kalau user sudah upgrade).
- **Send Report / Feedback**: Form untuk kirim keluhan atau saran (sesuai use case kamu).
- **Help Center / FAQ**: Cara pakai deteksi AI Kamera.
- **Logout**: Tombol keluar.

> **Kenapa ditaruh di Hamburger?** Supaya halaman utama (Home/Profile) tidak penuh dengan tombol-tombol administratif. Biarkan halaman utama fokus ke **Belajar**.

---

### 4. Alur "Nyambung" ke UI Pages

Semua navigasi ini akan bermuara di file **`MainWrapper`** (WidgetTree) yang kamu buat tadi. Begini logikanya:

1.  **User klik Bottom Nav**: `selectedPageNotifier` berubah $\rightarrow$ `body` Scaffold berganti antara `HomePage`, `LearningPage`, `LeaderboardPage`, atau `ProfilePage`.
2.  **User klik Notifikasi di App Bar**: Melakukan `Navigator.push` ke `NotificationPage`.
3.  **User klik Upgrade di Profile**: Melakukan `Navigator.push` ke `SubscriptionPage`.
4.  **User klik Feedback di Drawer**: Melakukan `Navigator.push` ke `FeedbackPage`.

---

### Visualisasi Navigasi dalam Folder:

```text
features/
├── home/ui/home_page.dart              <-- Bottom Nav 1
├── learning/ui/learning_page.dart      <-- Bottom Nav 2
├── leaderboard/ui/leaderboard_page.dart <-- Bottom Nav 3
├── profile/ui/profile_page.dart        <-- Bottom Nav 4
├── notifications/ui/notif_page.dart    <-- App Bar Action
├── subscription/ui/sub_page.dart       <-- Profile / Drawer Action
└── feedback/ui/report_page.dart        <-- Drawer Action
```

### Tips Final buat Ekik:

Karena kamu ada fitur **Latihan AI Kamera**, jangan masukkan kamera langsung di Bottom Nav. Kamera itu berat dan makan baterai. Masukkan dia sebagai tombol besar (Floating Action Button atau Card) di dalam halaman **Learning**. Jadi kamera hanya aktif saat user benar-benar mau latihan.

**Sudah siap buat `MainWrapper` dengan 4 menu ini, Kik?** Kalau butuh contoh kodingan `Drawer` atau `BottomNavigationBar` yang Material 3 banget, bilang ya!

Untuk direktori **`core/constants`**, prinsipnya adalah menampung semua nilai "mentah" (_hardcoded_) yang akan kamu panggil berkali-kali di berbagai fitur. Ini sangat krusial buat TA, karena jika penguji tanya, "Gimana kalau nama aplikasinya mau diganti?", kamu cukup tunjukkan satu file ini.

Saran saya, bagi menjadi beberapa file spesifik agar tidak menumpuk dalam satu file raksasa:

---

### 1. `app_strings.dart`

Menampung semua teks statis. Ini berguna jika nanti kamu mau buat fitur Multi-Bahasa (Indonesia/Inggris).

- **App Name:** `"Tutur.id"`
- **Slogan:** `"Belajar Isyarat Jadi Lebih Mudah"`
- **Error Messages:** `"Koneksi gagal, coba lagi nanti"`, `"Email atau password salah"`.
- **Onboarding Texts:** Judul dan deskripsi untuk slide pengenalan aplikasi.

### 2. `app_assets.dart`

Menampung alamat _path_ dari gambar, ikon, atau animasi Lottie. Kamu nggak perlu ngetik `"assets/images/logo.png"` di setiap halaman.

- **Images:** `static const String logo = "assets/images/logo.png";`
- **Icons:** Path untuk ikon kategori (Abjad, Angka).
- **Lottie/Animations:** Path untuk animasi sukses atau loading.
- **Models:** Path untuk file `.tflite` atau `.task` milik MediaPipe/AI kamu.

### 3. `app_keys.dart`

Menampung ID atau Key pihak ketiga (selain yang ada di `google-services.json`).

- **Firebase Collection Names:** `static const String usersCollection = "users";`, `static const String modulesCollection = "modules";`.
- **Shared Preferences Keys:** Key untuk menyimpan status "Sudah Login" atau "Tema Gelap".
- **Subscription IDs:** ID produk untuk paket langganan (jika menggunakan in-app purchase).

### 4. `app_sizes.dart`

Agar jarak (_padding/margin_) di seluruh aplikasi konsisten dan tidak asal tembak angka.

- **Paddings:** `static const double defaultPadding = 16.0;`
- **Radius:** `static const double cardRadius = 20.0;`
- **Icon Sizes:** `static const double iconSmall = 18.0;`

---

### Contoh Implementasi Profesional:

```dart
// lib/core/constants/app_assets.dart
class AppAssets {
  // Brand
  static const String logo = "assets/images/logo.png";

  // AI Models
  static const String handSignModel = "assets/models/hand_sign.tflite";

  // Animations
  static const String loadingLottie = "assets/animations/loading.json";
  static const String successCheck = "assets/animations/success.json";
}

// lib/core/constants/app_strings.dart
class AppStrings {
  static const String welcomeTitle = "Selamat Datang di Tutur.id";
  static const String cameraPermissionTitle = "Akses Kamera Dibutuhkan";
  static const String cameraPermissionDesc = "Kami butuh kamera untuk mendeteksi gerakan tanganmu.";

  // Fitur Subscription
  static const String premiumTitle = "Tutur.id Premium";
  static const String premiumDesc = "Buka semua modul dan hilangkan iklan.";
}
```

---

### Struktur Folder di `Core`:

```text
lib/core/constants/
├── app_assets.dart
├── app_strings.dart
├── app_keys.dart
└── app_sizes.dart
```

### Kenapa Ini Keren buat TA?

1.  **Refactoring Gampang:** Kalau kamu pindahin gambar ke folder lain, kamu cuma ubah di `app_assets.dart`, dan ribuan baris kode lainnya otomatis benar.
2.  **Kerapian:** Kode UI kamu bakal terlihat seperti ini: `Image.asset(AppAssets.logo)` daripada `Image.asset("assets/images/logo_fix_banget.png")`.
3.  **Profesionalitas:** Menunjukkan bahwa kamu paham manajemen aset dalam skala aplikasi besar.

**Kik, saran saya, buat `app_assets.dart` sekarang juga.** Karena saat kamu mulai bikin `HeroCarousel` atau `CategoryItem`, kamu pasti butuh manggil gambar-gambar itu. Sudah ada aset gambar atau model AI-nya?

Betul sekali, Kik! Folder `logic/` (atau kadang orang menyebutnya `providers/` atau `stores/`) adalah **"Pusat Komando"** aplikasi kamu. Di sini tempat kamu menaruh semua data yang sifatnya **dinamis**—data yang kalau berubah, UI-nya harus ikut berubah saat itu juga.

Untuk aplikasi sekelas **Tutur.id** yang punya fitur deteksi AI dan sistem belajar, berikut adalah daftar `Provider` yang wajib kamu siapkan di folder `logic/`:

### 1. `AuthProvider` (Wajib)

Ini yang paling krusial. Dia yang memegang status: "User ini sudah login belum?".

- **Data:** Objek `User?` dari Firebase, status `isLoading`.
- **Fungsi:** `loginWithGoogle()`, `signOut()`, dan nge-cek `authStateChanges`.
- **Manfaat:** Kalau `User` di provider ini `null`, aplikasi otomatis nampilin halaman Login. Kalau ada isinya, otomatis masuk ke Home.

### 2. `LearningProvider` (Jantung Aplikasi)

Karena Tutur.id adalah aplikasi edukasi, kamu butuh pengatur data materi.

- **Data:** List Modul (Abjad, Angka), Progres user (misal: "Abjad: 80% selesai").
- **Fungsi:** `fetchModules()`, `updateProgress()`, `markAsComplete()`.
- **Manfaat:** Jadi saat user selesai latihan satu huruf, angka progres di halaman Home langsung berubah secara _realtime_.

### 3. `DetectionProvider` (Khusus AI Kamera)

Ini untuk menghandle hasil dari MediaPipe/TFLite kamu agar tidak mengotori file UI Kamera.

- **Data:** Label hasil deteksi (misal: "A", "B", atau "Halo"), tingkat kepercayaan (_confidence score_).
- **Fungsi:** `updateLabel()`, `resetDetection()`.
- **Manfaat:** UI kamu tinggal "nontonin" provider ini. Begitu AI deteksi tangan "A", teks di layar kamera langsung berubah otomatis.

### 4. `SubscriptionProvider` (Sesuai Use Case)

Untuk mengelola fitur berbayar kamu.

- **Data:** Status `isPremium` (true/false).
- **Fungsi:** `checkSubscriptionStatus()`, `processUpgrade()`.
- **Manfaat:** Kamu bisa pakai ini buat ngunci modul tertentu. Misal: `if (!subProvider.isPremium) { lockModule(); }`.

---

### Struktur Folder `lib/core/logic/` atau `lib/features/xxx/logic/`:

Sesuai pembicaraan kita tentang struktur fitur, kamu bisa bagi begini:

```text
lib/
├── core/
│   └── logic/
│       ├── theme_provider.dart       # Global (Tema)
│       └── auth_provider.dart        # Global (Status Login)
├── features/
│   ├── learning/
│   │   └── logic/
│   │       └── learning_provider.dart # Spesifik Fitur Belajar
│   └── leaderboard/
│       └── logic/
│           └── leaderboard_provider.dart
```

### Cara Registrasi di `main.dart`:

Karena sekarang kamu punya banyak provider, gunakan `MultiProvider` agar kodenya tidak "menjorok ke dalam" (callback hell).

```dart
void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => LearningProvider()),
        // Tambahkan yang lain di sini...
      ],
      child: const MyApp(),
    ),
  );
}
```

### Kenapa Ini Penting buat TA?

Dosen akan sangat terkesan kalau kamu bisa menjelaskan **"Separation of Concerns"**.

- **UI:** Cuma buat nampilin data.
- **Logic (Provider):** Buat ngatur data.
- **Data (Service):** Buat ambil data dari internet/Firebase.

**Saran saya:** Setelah `ThemeProvider` beres, fokuslah ke `AuthProvider`. Itu fondasi awal sebelum kamu bisa narik data Modul atau Leaderboard.

Gimana Kik, sudah kebayang betapa "berkuasanya" folder `logic` ini di aplikasi kamu nanti? Ada yang mau kita buatkan _boilerplate_-nya dulu?

Pilihan yang tepat, Kik! Pakai **Provider** bakal bikin kamu lebih fokus ke fitur utama **Tutur.id**. Untuk implementasinya, kita akan bagi menjadi 3 langkah: **Logic**, **Setup (Root)**, dan **Usage (UI)**.

Berikut adalah panduan lengkapnya:

### 1. Buat File Logic (The Store)

Buat file baru di `lib/core/logic/theme_provider.dart`. Ini adalah "otak" yang menyimpan status apakah aplikasi sedang mode gelap atau terang.

```dart
// lib/core/logic/theme_provider.dart
import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  bool _isDark = false;
  bool get isDark => _isDark;

  // Getter untuk ThemeMode agar mudah dipanggil di MaterialApp
  ThemeMode get themeMode => _isDark ? ThemeMode.dark : ThemeMode.light;

  void toggleTheme() {
    _isDark = !_isDark;
    notifyListeners(); // Inilah yang memicu UI untuk berubah warna
  }
}
```

---

### 2. Setup di `main.dart` (The Root)

Agar `ThemeProvider` bisa diakses di semua halaman (Home, Profile, dll), kamu harus membungkus `MyApp` dengan `ChangeNotifierProvider`.

```dart
// main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/logic/theme_provider.dart';
import 'core/theme/app_theme.dart';
import 'app.dart';

void main() {
  runApp(
    // Membungkus seluruh aplikasi dengan Provider
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Di sini kita "mendengarkan" perubahan tema
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      title: 'Tutur.id',
      debugShowCheckedModeBanner: false,
      // Menggunakan AppTheme yang sudah kita buat sebelumnya
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      // Inilah kunci perubahannya:
      themeMode: themeProvider.themeMode,
      home: const MainWrapper(),
    );
  }
}
```

---

### 3. Implementasi di `CustomDrawer` (The Usage)

Sekarang, panggil fungsi `toggleTheme` di tombol yang tadi kita buat di Drawer.

```dart
// lib/core/widgets/navigation/custom_drawer.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Jangan lupa import
import '../../logic/theme_provider.dart'; // Import logic kamu

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    // Mengambil data isDark untuk animasi ikon
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDark;

    return NavigationDrawer(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(28, 32, 16, 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Tutur.id Menu', style: Theme.of(context).textTheme.titleSmall),

              IconButton(
                onPressed: () {
                  // Memicu perubahan tema secara global
                  context.read<ThemeProvider>().toggleTheme();
                },
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 500),
                  child: Icon(
                    isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                    key: ValueKey(isDark),
                    color: isDark ? Colors.orangeAccent : Colors.indigo,
                  ),
                ),
              ),
            ],
          ),
        ),
        // ... sisa menu drawer lainnya
      ],
    );
  }
}
```

---

### Perbedaan `context.read` vs `context.watch` (Tips buat Sidang TA):

Ini sering ditanyakan dosen, jadi kamu harus tahu bedanya:

- **`context.read<ThemeProvider>()`**: Digunakan di dalam fungsi (seperti `onPressed`). Ia hanya "memanggil" aksi tanpa terus-menerus memantau perubahan.
- **`context.watch<ThemeProvider>()`** (atau `Provider.of(context)`): Digunakan di dalam `build`. Ia akan membuat widget tersebut menggambar ulang (_rebuild_) setiap kali data di Provider berubah.

### Apa Keuntungannya Buat Tutur.id?

Dengan sistem ini, saat user klik tombol di Drawer:

1.  `toggleTheme()` dipanggil.
2.  `_isDark` berubah nilainya.
3.  `notifyListeners()` teriak ke seluruh aplikasi.
4.  `MaterialApp` di `main.dart` mendengar teriakan itu dan mengganti `themeMode`.
5.  **BOOM!** Seluruh aplikasi ganti warna dengan transisi yang halus.

**Gimana Kik? Sudah siap coba "Sihir" Provider ini di aplikasi kamu?** Kalau sudah jalan, kita bisa lanjut bahas integrasi Auth yang pakai folder `logic` tadi!
