import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_routes.dart';
import '../../provider/camera_provider.dart';

class CameraCaptureButton extends ConsumerWidget {
  const CameraCaptureButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 🎨 1. Membaca tema aktif dari context
    final theme = Theme.of(context);

    Future<void> handleTakePicture() async {
      final notifier = ref.read(cameraScreenProvider.notifier);

      // A. Ambil foto
      await notifier.takePicture(context);

      // B. Ambil file foto terbaru dari state
      final capturedImage = ref.read(cameraScreenProvider).capturedImage;

      if (capturedImage != null && context.mounted) {
        // 🚀 LANGSUNG MELOMPAT KE /TARGET MENGGUNAKAN NAMED ROUTE
        Navigator.of(context).pushNamed(
          AppRoutes.target, // Memanggil rute '/target'
          arguments: capturedImage, // Mengirimkan objek File ke sana
        );
      }
    }

    return Positioned(
      bottom: 40,
      left: 0,
      right: 0,
      child: Center(
        child: GestureDetector(
          onTap: handleTakePicture,
          child: Container(
            height: 70,
            width: 70,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              // 🎨 2. Menggunakan warna primary toska dari tema dengan opacity 0.3
              color: theme.colorScheme.primary.withOpacity(0.3),
              border: Border.all(
                // 🎨 3. Putih pembatas cincin otomatis menyesuaikan brightness
                color: theme.colorScheme.surface, 
                width: 4,
              ),
            ),
            child: Container(
              margin: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                // 🎨 4. Bola putih jepretan otomatis kontras
                color: theme.colorScheme.surface,
              ),
            ),
          ),
        ),
      ),
    );
  }
}