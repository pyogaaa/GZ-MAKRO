import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gz/features/camera/provider/camera_provider.dart';

import 'widgets/target_action_button.dart';
import 'widgets/target_app_slider.dart';
import 'widgets/target_gender_picker.dart';

class TargetScreen extends ConsumerStatefulWidget {
  final File imageFile;

  const TargetScreen({super.key, required this.imageFile});

  @override
  ConsumerState<TargetScreen> createState() => _TargetScreenState();
}

class _TargetScreenState extends ConsumerState<TargetScreen> {
  // 🎛️ Definisikan Ukuran Sheet Di Sini Agar Konsisten Di Semua Perhitungan
  static const double _initialSheetSize = 0.4; // Tinggi awal (40%)
  static const double _minSheetSize = 0.35;    // Tinggi minimal (35%)
  
  // 📏 🔥 KUNCINYA DI SINI! Kita kurangi Max Size Sheet menjadi 60% (0.6).
  // Ini akan MENYISAKAN 40% RUANG LEGA DI ATAS untuk foto horizontal yang jelas.
  static const double _maxSheetSize = 0.60;    // Tinggi maksimal panel (60%)

  final ValueNotifier<double> _sheetSizeNotifier = ValueNotifier<double>(_initialSheetSize);

  @override
  void dispose() {
    _sheetSizeNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Stack(
        children: [
          // 🖼️ AREA GAMBAR (DENGAN ROTASI OTOMATIS KE ARAH YANG BENAR DAN AREA LEGA)
          ValueListenableBuilder<double>(
            valueListenable: _sheetSizeNotifier,
            builder: (context, size, child) {
              // Hitung porsi rotasi (0.0 saat sheet di bawah, 1.0 saat sheet di atas)
              final t = ((size - _initialSheetSize) / (_maxSheetSize - _initialSheetSize)).clamp(0.0, 1.0);

              // Area sisa layar di atas sheet (Tersedia MINIMAL 40% layar berkat _maxSheetSize=0.6)
              final availableHeight = screenSize.height * (1.0 - size);

              return Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: availableHeight,
                child: Container(
                  // Padding disesuaikan agar gambar horizontal tidak terlalu mepet TopBar
                  padding: const EdgeInsets.fromLTRB(20, 80, 20, 10),
                  alignment: Alignment.center,
                  child: AnimatedRotation(
                    // 🔄 🔥 KUNCINYA DI SINI! Kita ubah arah putaran 🔥
                    // -0.25 adalah 90 derajat putar kiri (Anti-clockwise) agar sesuai kameramu.
                    turns: t * -0.25, 
                    duration: const Duration(milliseconds: 150),
                    curve: Curves.easeInOut,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      curve: Curves.easeInOut,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.15),
                            blurRadius: 15,
                            spreadRadius: 2,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Image.file(
                        widget.imageFile,
                        // 📏 🔥 KUNCINYA DI SINI! Kita pakai BoxFit.contain 🔥
                        // Ini memastikan foto UTUH dan JELAS menyesuaikan area horizontal lega yang tersedia.
                        fit: BoxFit.contain, 
                      ),
                    ),
                  ),
                ),
              );
            },
          ),

          // ❌ 3. TOMBOL CLOSE MELAYANG
          Positioned(
            top: 50,
            left: 20,
            child: GestureDetector(
              onTap: () {
                ref.read(cameraScreenProvider.notifier).resetPicture();
                Navigator.of(context).pop();
              },
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface.withOpacity(0.8),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.close_rounded,
                  color: theme.colorScheme.onSurface,
                  size: 24,
                ),
              ),
            ),
          ),

          // 📜 4. BOTTOM SHEET YANG BISA DIGESER
          NotificationListener<DraggableScrollableNotification>(
            onNotification: (notification) {
              _sheetSizeNotifier.value = notification.extent;
              return true;
            },
            child: DraggableScrollableSheet(
              initialChildSize: _initialSheetSize,
              minChildSize: _minSheetSize,
              maxChildSize: _maxSheetSize, // 📏 Menggunakan batas baru (0.6)
              snap: true,
              snapSizes: const [_initialSheetSize, _maxSheetSize],
              builder: (context, scrollController) {
                return Container(
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(28),
                      topRight: Radius.circular(28),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, -5),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // ➖ Handle Tarikan
                      Container(
                        margin: const EdgeInsets.only(top: 12, bottom: 8),
                        height: 5,
                        width: 50,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.onSurface.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),

                      // 📜 Isi Konten Target
                      Expanded(
                        child: SingleChildScrollView(
                          controller: scrollController,
                          physics: const ClampingScrollPhysics(),
                          padding: const EdgeInsets.symmetric(horizontal: 24.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 15),
                              _buildHeaderText(theme),
                              const SizedBox(height: 30),
                              const TargetAgeSlider(),
                              const SizedBox(height: 30),
                              const TargetGenderPicker(),
                              const SizedBox(height: 40),
                              TargetActionButton(imageFile: widget.imageFile),
                              const SizedBox(height: 30),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderText(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Pemilihan Target',
          style: TextStyle(
            fontFamily: 'SofiaPro',
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: theme.colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Tarik panel ke atas untuk melanjutkan pengisian AKG gizi anak.',
          style: TextStyle(
            fontFamily: 'SofiaPro',
            fontSize: 14,
            color: theme.colorScheme.onSurface.withOpacity(0.6),
          ),
        ),
      ],
    );
  }
}