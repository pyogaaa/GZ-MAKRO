import 'dart:io';
import 'package:flutter/material.dart';

import '../../features/detail_food/screens/food_detail_screen.dart';
import '../../features/home/screens/dashboard_screen.dart';
import '../../features/camera/screens/camera_screen.dart';
import '../../features/target_food/screens/target_screen.dart'; // 👈 1. Import screen detail gizi

class AppRoutes {
  static const String dashboard = '/';
  static const String camera = '/camera';
  static const String target = '/target';
  static const String foodDetail = '/food-detail'; // 👈 2. Buat konstanta string rute baru

  static Map<String, WidgetBuilder> routes = {
    dashboard: (context) => const DashboardScreen(),
    camera: (context) => const CameraScreen(),

    target: (context) {
      final args = ModalRoute.of(context)!.settings.arguments;
      if (args is File) {
        return TargetScreen(imageFile: args);
      }
      return const Scaffold(
        body: Center(child: Text("File gambar tidak ditemukan.")),
      );
    },

    // 🚀 3. Daftarkan Rute Detail Hasil Analisis Makanan
    foodDetail: (context) {
      final args = ModalRoute.of(context)!.settings.arguments;
      if (args is File) {
        return FoodDetailScreen(imageFile: args); // Mengirim file gambar ke screen detail
      }
      return const Scaffold(
        body: Center(child: Text("Data gambar detail tidak ditemukan.")),
      );
    },
  };
}