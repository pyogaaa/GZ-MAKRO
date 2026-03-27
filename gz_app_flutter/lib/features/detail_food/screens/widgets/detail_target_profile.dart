import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/food_detail_provider.dart';

class DetailTargetProfile extends ConsumerWidget {
  const DetailTargetProfile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final foodData = ref.watch(foodDetailStateProvider);

    return foodData.when(
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
      data: (data) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // 📦 1. Boks Usia (Kiri-Kanan)
          _buildHorizontalCard('Target Usia', data.targetAge, theme),
          const SizedBox(height: 12),

          // 📦 2. Boks Jenis Kelamin (Kiri-Kanan)
          _buildHorizontalCard('Jenis Kelamin', data.targetGender, theme),
          const SizedBox(height: 12),

          // 📦 3. Boks Alasan / Reasoning (Atas-Bawah) 👈 PERUBAHAN DI SINI
          _buildVerticalCard('Penjelasan', data.targetReason, theme),
        ],
      ),
    );
  }

  // ==========================================================
  // 🛠️ WIDGET 1: BOKS HORIZONTAL (Label Kiri, Value Kanan Pojok)
  // ==========================================================
  Widget _buildHorizontalCard(String label, String value, ThemeData theme) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.onSurface.withOpacity(0.05)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween, // Dorong ke ujung
        children: [
          // Label di Kiri
          Text(
            label,
            style: TextStyle(
              fontFamily: 'SofiaPro',
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: theme.colorScheme.onSurface,
            ),
          ),

          // Nilai di Kanan Pojok
          Text(
            value,
            style: TextStyle(
              fontFamily: 'SofiaPro',
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: theme.colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // 🛠️ WIDGET 2: BOKS VERTIKAL (Label Atas, Value Bawah) 👈 BARU
  // ==========================================================
  Widget _buildVerticalCard(String label, String value, ThemeData theme) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.onSurface.withOpacity(0.05)),
      ),
      child: Column( // 👈 Gunakan Column agar menumpuk ke bawah
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Label di Atas
          Text(
            label,
            style: TextStyle(
              fontFamily: 'SofiaPro',
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: theme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8), // Jarak antara label dan isi

          // Nilai/Teks Alasan di Bawah (Boleh multi-line)
          Text(
            value,
            // maxLines: 5, // Opsional: batasi jika terlalu panjang
            // overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: 'SofiaPro',
              fontSize: 16,
              fontWeight: FontWeight.w500, // Dibuat medium agar enak dibaca
              color: theme.colorScheme.onSurface,
              height: 1.5, // Jarak antar baris teks
            ),
          ),
        ],
      ),
    );
  }
}