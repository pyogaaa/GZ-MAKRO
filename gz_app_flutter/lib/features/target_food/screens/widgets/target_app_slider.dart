import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gz/features/target_food/provider/target_provider.dart';
import '../../../../core/themes/app_colors.dart';

class TargetAgeSlider extends ConsumerWidget {
  const TargetAgeSlider({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 🟢 1. Menggunakan provider yang baru (targetProfileProvider)
    final age = ref.watch(targetProfileProvider.select((s) => s.age));

    // 🟢 2. Ditambahkan .notifier agar bisa memanggil fungsi .setAge()
    final notifier = ref.read(targetProfileProvider.notifier);

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Usia Anak',
              style: TextStyle(
                fontFamily: 'SofiaPro',
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${age.toInt()} Tahun',
                style: TextStyle(
                  fontFamily: 'SofiaPro',
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: AppColors.primary,
            inactiveTrackColor: AppColors.primary.withOpacity(0.2),
            thumbColor: AppColors.primary,
            overlayColor: AppColors.primary.withOpacity(0.2),
            valueIndicatorColor: AppColors.primary,
            valueIndicatorTextStyle: const TextStyle(color: Colors.white),
          ),
          child: Slider(
            value: age,
            min: 7.0,
            max: 18.0,
            divisions: 11,
            label: '${age.toInt()} Tahun',
            onChanged: (value) => notifier.setAge(value), // Berjalan aman!
          ),
        ),
      ],
    );
  }
}