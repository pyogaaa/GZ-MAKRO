import 'dart:io';
import 'package:flutter/material.dart';

class TargetImagePreview extends StatelessWidget {
  final File imageFile;

  const TargetImagePreview({super.key, required this.imageFile});

  @override
  Widget build(BuildContext context) {
    // 🎨 1. Membaca tema aktif dari context
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    // 📐 Hitung tinggi maksimal agar fotonya tidak kepanjangan ke bawah
    final maxHeight = MediaQuery.of(context).size.width * 0.7; // 70% dari lebar layar

    return Container(
      // Memberi jarak atas-bawah agar tidak mepet widget lain
      padding: const EdgeInsets.symmetric(vertical: 25),
      alignment: Alignment.center, // 🎯 Pas di tengah layar
      child: RotatedBox(
        quarterTurns: 1, // 🔄 Tetap putar fotonya agar tiduran horizontal
        
        // 🌟 🔥 KUNCINYA DI SINI! Kita pakai PhysicalModel untuk BAYANGAN melayang 🔥
        child: PhysicalModel(
          // 🎨 2. Menggunakan warna surface (Bukan mutlak putih) agar menyatu dengan background tema
          color: theme.colorScheme.surface, 
          
          elevation: 10, // 🌫️ TINGKAT KETEBALAN BAYANGAN
          
          // 🎨 3. Menyesuaikan kelembutan bayangan berdasarkan mode gelap/terang
          shadowColor: Colors.black.withOpacity(isDarkMode ? 0.5 : 0.25), 
          
          borderRadius: BorderRadius.circular(16), // 🧱 LENGKUNGAN POJOK BAYANGAN
          clipBehavior: Clip.antiAlias, // Memotong foto mengikuti lengkungan
          
          child: Image.file(
            imageFile,
            // ↕️ Kita batasi tingginya saja secara lunak agar fotonya tidak kepanjangan
            height: maxHeight, 
            
            fit: BoxFit.contain, // 🔥 FOTO UTUH, TIDAK TERPOTONG!
          ),
        ),
      ),
    );
  }
}