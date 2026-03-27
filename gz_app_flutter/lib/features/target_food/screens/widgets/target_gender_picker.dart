import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gz/features/target_food/provider/target_provider.dart';

class TargetGenderPicker extends ConsumerWidget {
  const TargetGenderPicker({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedGender = ref.watch(targetProfileProvider.select((s) => s.gender));
    final notifier = ref.read(targetProfileProvider.notifier);
    final theme = Theme.of(context); // 🎨 Membaca tema aktif

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // 🏷️ Kiri: Teks Label Adaptif
        Text(
          'Jenis Kelamin',
          style: TextStyle(
            fontFamily: 'SofiaPro',
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: theme.colorScheme.onSurface, // 🎨 Otomatis hitam/putih
          ),
        ),

        // 🟢 Kanan: Tombol Laki-laki & Perempuan
        Row(
          children: [
            _GenderSmallCard(
              title: 'Laki-laki',
              icon: Icons.male,
              isSelected: selectedGender == 'Laki-laki',
              onTap: () => notifier.setGender('Laki-laki'),
              theme: theme, // 👈 Teruskan data tema
            ),
            const SizedBox(width: 5), // Menambah jarak sedikit biar gak dempetan
            _GenderSmallCard(
              title: 'Perempuan',
              icon: Icons.female,
              isSelected: selectedGender == 'Perempuan',
              onTap: () => notifier.setGender('Perempuan'),
              theme: theme,
            ),
          ],
        ),
      ],
    );
  }
}

// 🤏 Desain Kartu Gender yang Ramping
class _GenderSmallCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;
  final ThemeData theme; // 👈 Menampung data tema dari atas

  const _GenderSmallCard({
    required this.title,
    required this.icon,
    required this.isSelected,
    required this.onTap,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 11),
        decoration: BoxDecoration(
          // 🎨 Background mengikuti warna Primary Toska (aktif) atau Surface (tidak aktif)
          color: isSelected 
              ? theme.colorScheme.primary.withOpacity(0.15) 
              : theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected 
                ? theme.colorScheme.primary.withOpacity(0.5) 
                : theme.colorScheme.onSurface.withOpacity(0.15),
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 20,
              color: isSelected 
                  ? theme.colorScheme.primary 
                  : theme.colorScheme.onSurface.withOpacity(0.4),
            ),
            const SizedBox(width: 3),
            Text(
              title,
              style: TextStyle(
                fontFamily: 'SofiaPro',
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: isSelected 
                    ? theme.colorScheme.primary 
                    : theme.colorScheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}