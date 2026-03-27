import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'; // 👈 Tambahkan Riverpod

import 'core/constants/app_routes.dart';
import 'core/themes/app_themes.dart';

// 🔄 Ganti StatelessWidget menjadi ConsumerWidget agar Riverpod berjalan di tingkat aplikasi
class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: 'GZ Macro',
      debugShowCheckedModeBanner: false,

      // 🌓 Sinkronisasi dengan sistem tema bawaan HP pengguna secara otomatis
      themeMode: ThemeMode.system, 

      // ☀️ Memanggil konfigurasi tema terang dari AppTheme
      theme: AppTheme.lightTheme,

      // 🌙 Memanggil konfigurasi tema gelap dari AppTheme (Menyambungkan yang terputus)
      darkTheme: AppTheme.darkTheme,

      // 📍 Menentukan rute halaman awal saat aplikasi dibuka ('/')
      initialRoute: AppRoutes.dashboard, 

      // 🗺️ Membaca seluruh peta rute navigasi yang sudah kamu daftarkan
      routes: AppRoutes.routes,
    );
  }
}