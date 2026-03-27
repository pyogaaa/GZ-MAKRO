import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_routes.dart';
import '../../provider/camera_provider.dart';

class CameraTopBar extends ConsumerStatefulWidget {
  final CameraController controller;

  const CameraTopBar({super.key, required this.controller});

  @override
  ConsumerState<CameraTopBar> createState() => _CameraTopBarState();
}

class _CameraTopBarState extends ConsumerState<CameraTopBar> {
  bool _isFlashOn = false;

  Future<void> _toggleFlash() async {
    try {
      if (_isFlashOn) {
        await widget.controller.setFlashMode(FlashMode.off);
      } else {
        await widget.controller.setFlashMode(FlashMode.torch);
      }
      setState(() {
        _isFlashOn = !_isFlashOn;
      });
    } catch (e) {
      debugPrint("Gagal mengontrol flash: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🎨 1. Membaca tema aktif
    final theme = Theme.of(context);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildCircleButton(
              theme: theme,
              icon: Icons.arrow_back_ios_new,
              onPressed: () {
                ref.read(cameraScreenProvider.notifier).resetForHome();

                Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRoutes.dashboard,
                  (route) => false,
                );
              },
            ),
            Row(
              children: [
                _buildCircleButton(
                  theme: theme,
                  icon: _isFlashOn ? Icons.flash_on : Icons.flash_off,
                  onPressed: _toggleFlash,
                  // 🎨 2. Flash aktif tetap kuning cerah, tapi saat mati mengikuti onSurface
                  iconColor: _isFlashOn ? Colors.yellow : theme.colorScheme.onSurface,
                ),
                const SizedBox(width: 12),
                _buildCircleButton(
                  theme: theme,
                  icon: Icons.help_outline,
                  onPressed: () => _showMessage(context, "Membuka bantuan...", theme),
                ),
                const SizedBox(width: 12),
                _buildCircleButton(
                  theme: theme,
                  icon: Icons.photo_library_outlined,
                  onPressed: () => _showMessage(context, "Membuka galeri...", theme),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showMessage(BuildContext context, String message, ThemeData theme) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: TextStyle(color: theme.colorScheme.onSurface), // 🎨 SnackBar mengikuti tema
        ),
        backgroundColor: theme.colorScheme.surface,
      ),
    );
  }

  Widget _buildCircleButton({
    required ThemeData theme, // 👈 Memasukkan tema ke parameter
    required IconData icon,
    required VoidCallback onPressed,
    Color? iconColor,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: 45,
        width: 45,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          // 🎨 3. Menggunakan warna surface dengan opacity agar tetap estetik
          color: theme.colorScheme.surface.withOpacity(0.4),
          border: Border.all(
            color: theme.colorScheme.onSurface.withOpacity(0.2),
            width: 1.5,
          ),
        ),
        // 🎨 4. Jika iconColor null (default), gunakan onSurface dari tema
        child: Icon(
          icon,
          color: iconColor ?? theme.colorScheme.onSurface,
          size: 22,
        ),
      ),
    );
  }
}