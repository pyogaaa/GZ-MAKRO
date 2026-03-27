import 'package:flutter/material.dart';

class CameraLabel extends StatelessWidget {
  const CameraLabel({super.key});

  @override
  Widget build(BuildContext context) {
    // 🎨 1. Membaca tema aktif dari context
    final theme = Theme.of(context);

    return Positioned(
      bottom: 130,
      left: 0,
      right: 0,
      child: Center(
        child: Opacity(
          opacity: 0.85,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Makronutrisi ',
                style: TextStyle(
                  fontFamily: 'SofiaPro',
                  // 🎨 2. Menggunakan onSurface agar kontras (Putih saat gelap, Hitam saat terang)
                  color: theme.colorScheme.surface,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Image.asset(
                'assets/images/GZ.png', // Sesuaikan path logo kamu
                height: 45,
                width: 45,
                fit: BoxFit.contain,
              ),
            ],
          ),
        ),
      ),
    );
  }
}