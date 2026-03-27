import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/food_detail_provider.dart';

class DetailValidationCard extends StatefulWidget {
  const DetailValidationCard({super.key});

  @override
  State<DetailValidationCard> createState() => _DetailValidationCardState();
}

class _DetailValidationCardState extends State<DetailValidationCard> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 60,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: theme.colorScheme.onSurface.withOpacity(0.06),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              _buildTabItem(0, 'Hasil Analisis', theme),
              _buildTabItem(1, 'Rekomendasi', theme),
            ],
          ),
        ),
        const SizedBox(height: 20),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: Consumer(
            builder: (context, ref, _) {
              final foodData = ref.watch(foodDetailStateProvider);
              return foodData.when(
                loading: () => const SizedBox.shrink(),
                error: (_, __) => const SizedBox.shrink(),
                data: (data) => _selectedTab == 0
                    ? _buildHasilContent(theme, data)
                    : _buildRekomendasiContent(theme, data),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildTabItem(int index, String title, ThemeData theme) {
  final isSelected = _selectedTab == index;
  return Expanded(
    child: GestureDetector(
      onTap: () => setState(() => _selectedTab = index),
      child: AnimatedContainer(
        height: 57, // 👈 KUNCI 1: Mengunci tinggi boks secara kaku agar font 16 muat
        duration: const Duration(milliseconds: 200),
        alignment: Alignment.center, // 👈 KUNCI 2: Memaksa teks kaku berada tepat di tengah boks
        decoration: BoxDecoration(
          color: isSelected ? theme.colorScheme.secondary : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          title,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontFamily: 'SofiaPro',
            fontSize: 16, // 👈 Kunci font tetap 16 pilihanmu!
            fontWeight: FontWeight.w700,
            color: isSelected
                ? theme.colorScheme.surface
                : theme.colorScheme.onSurface.withOpacity(0.6),
          ),
        ),
      ),
    ),
  );
}

  Widget _buildHasilContent(ThemeData theme, FoodDetailState data) {
    return Column(
      key: const ValueKey(
        0,
      ), // Diperlukan AnimatedSwitcher agar transisinya mulus karsa
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Hasil',
              style: TextStyle(
                fontFamily: 'SofiaPro',
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 4),
            // Status Gizi (Sesuai AKG / Kurang / Lebih)
            Text(
              data.analysisStatus,
              style: TextStyle(
                fontFamily: 'SofiaPro',
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: theme
                    .colorScheme
                    .primary, // Menyesuaikan tema warna utamamu
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),

        // Deskripsi Status (Maksimal 1 Baris)
        Text(
          data.analysisText,
          maxLines: 1, // 👈 Kunci kaku 1 baris
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontFamily: 'SofiaPro',
            fontSize: 16,
            color: theme.colorScheme.onSurface.withOpacity(0.7),
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget _buildRekomendasiContent(ThemeData theme, FoodDetailState data) {
    return Container(
      key: const ValueKey(1),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: theme.colorScheme.onSurface.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.auto_awesome_rounded,
                color: theme.colorScheme.primary,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Rekomendasi Gizi Pintar',
                style: TextStyle(
                  fontFamily: 'SofiaPro',
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: theme.colorScheme.onSurface,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            data.recommendationText,
            style: TextStyle(
              fontFamily: 'SofiaPro',
              fontSize: 14,
              color: theme.colorScheme.onSurface.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }
}
