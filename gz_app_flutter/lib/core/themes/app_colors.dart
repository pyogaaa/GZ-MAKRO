import 'package:flutter/material.dart';

class AppColors {
  // ==========================================
  // ⭐ WARNA UTAMA (BRANDING)
  // ==========================================
  static const Color primary = Color(
    0xFF70B9BE,
  ); // Toska utama (Tombol Aktif, Highlight)

  // ==========================================
  // ☀️ WARNA TEMA TERANG (LIGHT MODE)
  // ==========================================
  static const Color lightBackground = Colors.white; // Background layar utama
  static const Color lightAppBar = Colors.white;
  static const Color lightText = Colors.black;

  // 🥈 Secondary Terang (Tombol Batal, Chip Filter, Aksen hiasan)
  static const Color lightSecondary = Color(
    0xFF042628,
  ); // Teks gelap di atas background secondary
  static const Color lightOnSecondary = Color(
    0xFFE0F2F1,
  ); // Toska sangat muda cerah

  // 🧊 Surface Terang (Latar belakang Card, Dialog, Popup)
  static const Color lightSurface = Colors.white;
  static const Color lightOnSurface = Colors.black; // Teks di atas Card/Dialog

  // ==========================================
  // 🌙 WARNA TEMA GELAP (DARK MODE)
  // ==========================================
  static const Color darkBackground = Color(
    0xFF042628,
  ); // Hijau botol pekat gelap
  static const Color darkAppBar = Color(0xFF042628);
  static const Color darkText = Colors.white;

  // 🥈 Secondary Gelap
  static const Color darkSecondary = Color(
    0xFF70B9BE,
  ); // Toska gelap redup agar tidak silau
  static const Color darkOnSecondary =
      Colors.white; // Teks putih di atas secondary gelap

  // 🧊 Surface Gelap
  static const Color darkSurface = Colors.black; // Sedikit lebih terang dari Background agar Card terlihat menonjol
  static const Color darkOnSurface = Colors.white;

static const Color grey = Color(0xFFE6EBF2);
}
