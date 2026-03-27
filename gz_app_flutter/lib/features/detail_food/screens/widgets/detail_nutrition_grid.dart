import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/themes/app_colors.dart';
import '../../providers/food_detail_provider.dart';

class DetailNutritionGrid extends ConsumerWidget {
  const DetailNutritionGrid({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final foodData = ref.watch(foodDetailStateProvider);

    return foodData.when(
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
      data: (data) => GridView.count(
        padding: EdgeInsets.zero,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        childAspectRatio: 3.5,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        children: [
          _item(Icons.bolt, data.calories, theme),
          _item(Icons.fitness_center, data.protein, theme),
          _item(Icons.opacity, data.fat, theme),
          _item(Icons.rice_bowl, data.carbs, theme),
          _item(Icons.grass, data.serat, theme),
          _item(Icons.local_drink, data.air, theme),
        ],
      ),
    );
  }

  Widget _item(IconData icon, String value, ThemeData theme) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.grey,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: theme.colorScheme.secondary, size: 25),
        ),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(value,
                style: TextStyle(
                    fontFamily: 'SofiaPro',
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: theme.colorScheme.onSurface)),
          ],
        ),
      ],
    );
  }
}