import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

class CameraScreenState {
  final List<CameraDescription> availableCameras;
  final CameraController? controller;
  final bool isInitialized;
  final String? error;
  final File? capturedImage;
  

  CameraScreenState({
    required this.availableCameras,
    this.controller,
    required this.isInitialized,
    this.error,
    this.capturedImage,
  });

  CameraScreenState copyWith({
    List<CameraDescription>? availableCameras,
    CameraController? controller,
    bool? isInitialized,
    String? error,
    File? capturedImage,
  }) {
    return CameraScreenState(
      availableCameras: availableCameras ?? this.availableCameras,
      controller: controller ?? this.controller,
      isInitialized: isInitialized ?? this.isInitialized,
      error: error ?? this.error,
      capturedImage: capturedImage ?? this.capturedImage,

    );
  }
}

class CameraScreenNotifier extends StateNotifier<CameraScreenState> {
  CameraScreenNotifier()
    : super(CameraScreenState(availableCameras: [], isInitialized: false));

  bool _isInitializing = false;

  Future<void> initialize() async {
    if (state.isInitialized || _isInitializing) return;

    _isInitializing = true;

    try {
      final cameras = await availableCameras();
      state = state.copyWith(availableCameras: cameras);

      if (cameras.isEmpty) {
        state = state.copyWith(error: 'Tidak ada kamera ditemukan');
        _isInitializing = false;
        return;
      }

      final backCamera = cameras.first;

      final controller = CameraController(
        backCamera,
        ResolutionPreset.medium,
        enableAudio: false,
      );

      await controller.initialize();

      state = state.copyWith(
        controller: controller,
        isInitialized: true,
        error: null,
      );
    } catch (e) {
      state = state.copyWith(error: 'Gagal inisialisasi kamera: $e');
    } finally {
      _isInitializing = false;
    }
  }

  Future<void> takePicture(BuildContext context) async {
  final controller = state.controller;

  if (controller == null || !controller.value.isInitialized) {
    state = state.copyWith(error: 'Kamera belum siap');
    return;
  }

  if (controller.value.isTakingPicture) {
    debugPrint("Kamera sedang sibuk, abaikan klik ganda.");
    return;
  }

  try {
    // 📸 1. Jepret fotonya ke cache memori HP bawaan kamera
    final XFile file = await controller.takePicture();

    // ⏸️ 2. PAUSE PREVIEW (Layar membeku agar pengguna tahu foto sudah diambil)
    await controller.pausePreview();

    // 📁 3. Menentukan lokasi penyimpanan permanen di Dokumen Aplikasi
    final Directory appDir = await getApplicationDocumentsDirectory();
    final String picturesPath = path.join(appDir.path, 'Pictures', 'GiziApp');
    await Directory(picturesPath).create(recursive: true);

    final String timestamp = DateTime.now().millisecondsSinceEpoch.toString();
    final String filePath = path.join(picturesPath, '$timestamp.png');

    // 💾 4. Simpan XFile ke File sistem bungkusan lokal dart:io
    final File finalImage = File(filePath);
    await finalImage.writeAsBytes(await file.readAsBytes());

    // 🟢 5. Update state capturedImage agar UI tahu foto sudah siap dikirim
    state = state.copyWith(capturedImage: finalImage);

    debugPrint('Foto sukses disimpan di direktori internal: ${finalImage.path}');
  } catch (e) {
    // Jika gagal di tengah jalan, lepas pembekuan kamera
    await controller?.resumePreview();
    state = state.copyWith(error: 'Gagal mengambil foto: $e');
    debugPrint('Error saat menjepret: $e');
  }
}

void resetPicture() {
  // 1. Matikan pembekuan kamera fisik agar jalan kembali
  state.controller?.resumePreview();

  // 2. Beri jeda 100 milidetik agar hardware siap, lalu reset data ke null
  Future.delayed(const Duration(milliseconds: 100), () {
    state = state.copyWith(capturedImage: null);
  });
}

// 🏠 KHUSUS UNTUK PINDAH KE HOME / BERANDA
void resetForHome() {
  // Langsung matikan preview total agar hemat baterai
  state.controller?.pausePreview(); 
  
  // Reset data gambar ke null tanpa membangunkan kamera fisik lagi
  state = state.copyWith(capturedImage: null);
}

  @override
  void dispose() {
    super.dispose();
  }
}

final cameraScreenProvider =
    StateNotifierProvider<CameraScreenNotifier, CameraScreenState>((ref) {
      return CameraScreenNotifier();
    });
