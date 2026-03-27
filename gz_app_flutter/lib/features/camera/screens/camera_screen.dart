import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../provider/camera_provider.dart';
import 'widget/camera_capture_button.dart';
import 'widget/camera_laser_line.dart';
import 'widget/camera_live_preview.dart';
import 'widget/camera_top_bar.dart';
import 'widget/camera_label.dart';

class CameraScreen extends ConsumerStatefulWidget {
  const CameraScreen({super.key});

  @override
  ConsumerState<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends ConsumerState<CameraScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      ref.read(cameraScreenProvider.notifier).initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    final cameraState = ref.watch(cameraScreenProvider);

    // Cek apakah controller sudah siap atau belum (true/false)
    final isCameraReady =
        cameraState.isInitialized && cameraState.controller != null;

    return Scaffold(
      backgroundColor: Colors.black, // Tetap hitam pekat khas kamera
      body: Stack(
        children: [
          // 📸 1. Preview Kamera (Hanya muncul jika sudah siap, jika belum kotak hitam kosong)
          if (isCameraReady)
            CameraLivePreview(controller: cameraState.controller!)
          else
            Container(
              color: Colors.black,
            ), // Langsung hitam instan tanpa loading!
          // 🔴 2. Laser Bidik (Langsung muncul sejak awal tanpa nunggu kamera!)
          const CameraLaserLine(),

          // 🔝 3. Tombol Atas (Flash, Back, dll)
          if (isCameraReady)
            CameraTopBar(controller: cameraState.controller!)
          else
            const SizedBox.shrink(), // Disembunyikan dulu seperseribu detik biar tidak error null
          // 🏷️ 4. Label Informasi (Langsung muncul sejak awal!)
          const CameraLabel(),

          // 🔘 5. Tombol Jepret (Langsung muncul sejak awal!)
          const CameraCaptureButton(),
        ],
      ),
    );
  }
}
