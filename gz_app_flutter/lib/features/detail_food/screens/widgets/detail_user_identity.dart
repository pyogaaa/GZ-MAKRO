import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/food_detail_provider.dart';

class DetailUserIdentity extends ConsumerWidget {
  const DetailUserIdentity({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final foodData = ref.watch(foodDetailStateProvider);

    return foodData.when(
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
      data: (data) => Column( // 👈 1. Bungkus dengan Column agar label "Pengguna" di atas
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 👤 Label statis ditaruh di paling atas
          Text(
            'Pengguna',
            style: TextStyle(
              fontFamily: 'SofiaPro',
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: theme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 12), // Jarak ke bawah

          Row( // 👈 2. Row ditaruh di bawahnya untuk Icon + Teks Identitas
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: theme.colorScheme.primary.withOpacity(0.2),
                child: Icon(Icons.person, color: theme.colorScheme.primary),
              ),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🏷️ Nama Pengguna
                  Text(
                    data.userName,
                    style: TextStyle(
                      fontFamily: 'SofiaPro',
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),

                  // 🎖️ Peran/Role Pengguna
                  Text(
                    data.userRole,
                    style: TextStyle(
                      fontFamily: 'SofiaPro',
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: theme.colorScheme.onSurface.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}