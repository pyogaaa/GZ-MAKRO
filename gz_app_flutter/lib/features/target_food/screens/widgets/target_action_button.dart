import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_routes.dart';
import '../../provider/target_provider.dart';

class TargetActionButton extends ConsumerWidget {
  final File imageFile;

  const TargetActionButton({super.key, required this.imageFile});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(targetProfileProvider);
    final notifier = ref.read(targetProfileProvider.notifier);

    final theme = Theme.of(context);

    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: state.isLoading
            ? null
            : () async {
                notifier.setLoading(true);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    backgroundColor: theme.colorScheme.surface,
                    content: Text(
                      'Memproses gizi untuk ${state.gender}, ${state.age.toInt()} thn...',
                      style: TextStyle(
                        fontFamily: 'SofiaPro',
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                  ),
                );

                // ⏳ 2. Simulasi delay pengiriman atau proses API Gemini
                await Future.delayed(const Duration(seconds: 1));
                notifier.setLoading(false);

                // 🚀 3. PANGGIL HALAMAN DETAIL (Melompat & mengoper data foto)
                if (context.mounted) {
                  Navigator.pushNamed(
                    context,
                    AppRoutes.foodDetail,
                    arguments: imageFile, // Melempar File sebagai argumen
                  );
                }
              },
        style: ElevatedButton.styleFrom(
          backgroundColor: theme.colorScheme.primary,
          foregroundColor: theme.colorScheme.onPrimary,
          disabledBackgroundColor: theme.colorScheme.primary.withOpacity(0.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 0,
        ),
        child: state.isLoading
            ? SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(
                  color: theme.colorScheme.onPrimary,
                  strokeWidth: 2.5,
                ),
              )
            : Text(
                'Lanjut',
                style: TextStyle(
                  fontFamily: 'SofiaPro',
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: theme.colorScheme.onPrimary,
                ),
              ),
      ),
    );
  }
}