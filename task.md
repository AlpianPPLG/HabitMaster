Aku Mau Kamu Buat Banyak Halaman Dan Sudah Jadi

Aku Mau Kamu Pertama-tama Lakukan Setup Project Flutter Nya Beserta Semua Library Nya

Aku Mau Membuat Projek Mobile App (Tanpa Backend) Yaitu HabitMaster Pro: Task & Habit Tracker with Streaks Menggunakan Dart + Flutter + Drift (Moor) + Provider/Riverpod

Tolong Kamu Kerjakan Dengan Proper, Modern, Professional, Dan Tanpa Spagheti Code. Proyek ini harus menjadi benchmark untuk aplikasi produktivitas berbasis database lokal.

Konsep Proyek:
HabitMaster Pro adalah aplikasi pelacakan kebiasaan dan manajemen tugas harian yang berfungsi sepenuhnya offline. Aplikasi ini membantu pengguna membangun kebiasaan positif dan mempertahankan motivasi melalui perhitungan streaks yang akurat dan visualisasi kemajuan. Semua data disimpan secara lokal menggunakan Drift (Moor) yang merupakan reactive persistence yang kuat untuk Flutter.

Fitur Utama yang Dikerjakan:
1. Habit & Task Management (CRUD)
Habit Creation: Pengguna dapat membuat kebiasaan baru, menetapkan frekuensi (Harian, Mingguan, Hari Tertentu), dan warna ikon.
Daily Check-off: Antarmuka yang mudah digunakan untuk menandai kebiasaan atau tugas harian sebagai selesai.
Periodic Tasks: Dukungan penuh untuk tugas yang berulang (misalnya, membayar tagihan bulanan).
2. Streaks & Visualisasi (Kompleksitas Data Lokal)
Streak Counter: Logika Dart/Drift yang menghitung Current Streak (hari beruntun saat ini) dan Longest Streak (terpanjang yang pernah dicapai) untuk setiap kebiasaan.
Calendar View: Tampilan kalender bulanan yang menandai hari-hari kebiasaan berhasil diselesaikan.
Progress Bars: Visualisasi persentase penyelesaian harian.
3. Data Persistence & State Management
Database Drift: Penggunaan Drift (Moor) untuk skema database relasional yang kuat, memungkinkan query kompleks untuk perhitungan streaks.
State Management (Riverpod/Provider): Digunakan untuk menyediakan stream data real-time dari database Drift ke widget UI, memastikan dashboard diperbarui secara instan saat pengguna menyelesaikan tugas.

Struktur Proyek Flutter (lib Folder)
Struktur ini mengikuti pola MVC/Clean Architecture sederhana yang cocok untuk aplikasi yang berfokus pada data lokal.

Library (Dependencies) yang Dibutuhkan
Aplikasi ini memerlukan persistence yang kuat dan state management yang reaktif.

Dependencies Utama (pubspec.yaml)
Library	Deskripsi
flutter	Flutter SDK
drift	Database lokal (Moor) untuk persistence SQLite.
sqlite3_flutter_libs	Implementasi SQLite untuk Flutter.
path_provider	Untuk menemukan lokasi penyimpanan database.
intl	Untuk formatting tanggal dan waktu yang fleksibel.
Dependencies State Management & Code Generation
Library	Deskripsi
flutter_riverpod / provider	State Management pilihan Anda (disarankan Riverpod untuk modernitas).
build_runner	Tool untuk menjalankan code generation.
drift_dev	Code generator khusus untuk Drift.
freezed / json_serializable	(Opsional) Untuk membuat model data yang immutable dan aman.
flutter_local_notifications	(Opsional) Untuk mengirim pengingat kebiasaan harian (tanpa backend).

*CATATAN: Untuk Struktur Projek Di Bawah Ini Hanya Lah Contoh Semata, Aku Mau Kamu Kembangkan Lebih Jauh Lebih Kompleks, Terstruktur, Professional, Moderm Dan Responsive

Struktur Proyek Flutter (Clean Architecture)

lib/
├── core/                       # Inti Aplikasi (Abstraksi Global)
│   ├── constants/              # Konstanta Aplikasi (Colors, Strings, Durations)
│   ├── error/                  # Kelas Exception dan Failure Kustom
│   │   └── failure.dart
│   ├── theme/                  # Konfigurasi Tema (Tailwind-like color scheme)
│   └── util/                   # Fungsi utilitas generik (Date formatting, Helpers)
│
├── features/                   # Modul Fungsionalitas Utama (Fitur Bisnis)
│   ├── habits/
│   │   ├── domain/             # (Logika Bisnis Murni)
│   │   │   ├── entities/       # Model Data Murni (HabitEntity, Streak)
│   │   │   ├── repositories/   # Interface Repositori (IHabitRepository)
│   │   │   └── usecases/       # Logika Bisnis (GetStreaksUseCase, CompleteHabitUseCase)
│   │   ├── data/               # (Implementasi Data)
│   │   │   ├── datasources/    # Implementasi Akses Data (DriftHabitDataSource)
│   │   │   └── repositories/   # Implementasi Repositori (HabitRepositoryImpl)
│   │   └── presentation/       # (UI & State)
│   │       ├── providers/      # Riverpod Providers untuk UI State
│   │       ├── widgets/
│   │       └── screens/        # Habit List, Habit Detail, Habit Form
│   │
│   └── tasks/                  # Modul Manajemen Tugas (To-Do List)
│       ├── domain/
│       ├── data/
│       └── presentation/
│
├── infra/                      # Infrastruktur (Database & External Dependencies)
│   ├── database/               # Konfigurasi Drift Database
│   │   ├── app_database.dart   # Main Database Class
│   │   ├── tables/             # Semua definisi tabel (.dart)
│   │   │   ├── habit_table.dart
│   │   │   └── task_log_table.dart
│   │   └── converters/         # Konverter tipe data kustom (misal: JSON ke Dart List)
│   ├── injection_container.dart# Setup dependensi (Dependency Injection dengan Riverpod)
│   └── notifications/          # Implementasi Notifikasi Lokal (platform specific code)
│
└── main.dart

Penjelasan Kompleksitas Berdasarkan Struktur:
1. Lapisan Domain (Fokus pada features/*/domain)
Tanggung Jawab: Berisi hanya aturan bisnis. Tidak ada kode Flutter, Dart, atau Drift.
Kompleksitas: Kelas HabitEntity dibuat menggunakan freezed untuk memastikan immutability (tidak bisa diubah). Logika perhitungan streak akan dikapsulasi dalam GetStreaksUseCase.
2. Lapisan Data (Fokus pada features/*/data)
Tanggung Jawab: Mengkonversi data dari database (Drift DAO) menjadi model Domain (Entity).
Kompleksitas: HabitRepositoryImpl harus menangani query Drift (SQL Lite) yang kompleks, termasuk:
Query untuk mencari hari yang hilang dalam streak.
Query yang menggabungkan HabitTable dan TaskLogTable untuk memvalidasi penyelesaian.
3. Lapisan Infrastruktur (infra/database)
Tanggung Jawab: Tempat di mana code generation Drift (Moor) terjadi.
Kompleksitas: Penggunaan Type Converters kustom jika kita menyimpan tipe data kompleks di SQLite (misalnya, menyimpan daftar hari dalam pola pengulangan kebiasaan sebagai JSON string).
4. State Management (features/*/presentation/providers)
Kompleksitas: Menggunakan AsyncNotifier/Notifier dari Riverpod. Misalnya, HabitListProvider akan memanggil GetHabitsUseCase dan memaparkan state (AsyncValue<List<HabitEntity>>) ke UI, menangani loading dan error state secara elegan.