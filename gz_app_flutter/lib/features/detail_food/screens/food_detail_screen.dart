import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Import sub-widgets
import '../providers/food_detail_provider.dart';
import 'widgets/detail_nutrition_grid.dart';
import 'widgets/detail_target_profile.dart';
import 'widgets/detail_title_desc.dart';
import 'widgets/detail_top_actions.dart';
import 'widgets/detail_user_identity.dart';
import 'widgets/detail_validation_card.dart';

class FoodDetailScreen extends ConsumerStatefulWidget {
  final File imageFile;

  const FoodDetailScreen({super.key, required this.imageFile});

  @override
  ConsumerState<FoodDetailScreen> createState() => _FoodDetailScreenState();
}

class _FoodDetailScreenState extends ConsumerState<FoodDetailScreen> {
  static const double _minSheetSize = 0.70;
  static const double _maxSheetSize = 0.95;

  @override
  void initState() {
    super.initState();
    // 🚀 OTOMATIS MEMICU TEMBAKAN PYTHON SAAT HALAMAN DIBUKA
    Future.microtask(() {
      ref.read(foodDetailStateProvider.notifier).hitungGiziSerealTime();
    });
  }

// ... bagian atas kode impor dan initState kamu tetap sama

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final screenSize = MediaQuery.of(context).size;

    final foodDataAsync = ref.watch(foodDetailStateProvider);
    
    // 🔍 Deteksi kaku: Apakah data berhasil ditarik dan statusnya ACCEPT?
    final bool isReady = foodDataAsync.hasValue && 
        foodDataAsync.value!.analysisStatus != "REJECT"; 

    final double imageWidth = screenSize.width - 150;
    final double topPositionWhenLoading = (screenSize.height / 2) - (imageWidth / 2) - 80; 
    final double topPositionWhenReady = 75.0; 

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        top: false,
        child: Stack(
          children: [
            // 🖼️ 1. GAMBAR LANDSCAPE ANIMASI
            AnimatedPositioned(
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeInOutCubic,
              top: isReady ? topPositionWhenReady : topPositionWhenLoading,
              left: 75,
              right: 75,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: RotatedBox(
                  quarterTurns: -1,
                  child: Image.file(
                    widget.imageFile,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),

            // ⚪ 2. OVERLAY GRADASI
            if (isReady)
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: screenSize.height * 0.30 * 0.75,
                child: IgnorePointer(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.white, Colors.white.withOpacity(0.0)],
                        stops: const [0.0, 0.85],
                      ),
                    ),
                  ),
                ),
              ),

            // ❤️ 3. TOMBOL AKSI ATAS
            const DetailTopActions(),

            // ⏳ 4. KONDISI LOADING, ERROR, ATAU DATA READY
            foodDataAsync.when(
              loading: () => _buildLoadingState(theme),
              error: (err, stack) => _buildErrorState(err, theme),
              data: (data) {
                // 🛑 JIKA BUKAN MAKANAN (REJECT), TAMPILKAN PERINGATAN (BUKAN SHEET)
                if (data.analysisStatus == "REJECT") {
                  return _buildRejectedOverlay(context, data, theme);
                }

                // ✅ JIKA MAKANAN (ACCEPT), TAMPILKAN SHEET ISIAN GIZI
                return _buildSuccessSheet(context, theme);
              },
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // 🛠️ WIDGET STATE 1: LOADING
  // ==========================================
  Widget _buildLoadingState(ThemeData theme) {
    return Positioned(
      bottom: 100,
      left: 0,
      right: 0,
      child: Column(
        children: [
          CircularProgressIndicator(color: theme.colorScheme.primary),
          const SizedBox(height: 15),
          const Text(
            "Menganalisis Gizi via Gemini...",
            style: TextStyle(fontFamily: 'SofiaPro', fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // 🛠️ WIDGET STATE 2: ERROR
  // ==========================================
  Widget _buildErrorState(Object err, ThemeData theme) {
    return Positioned(
      bottom: 100,
      left: 24,
      right: 24,
      child: Column(
        children: [
          Icon(Icons.error_outline, color: theme.colorScheme.error, size: 40),
          const SizedBox(height: 10),
          Text(
            "Gagal Terkoneksi ke Python:\n$err",
            textAlign: TextAlign.center,
            style: TextStyle(color: theme.colorScheme.error, fontFamily: 'SofiaPro'),
          ),
          const SizedBox(height: 15),
          ElevatedButton(
            onPressed: () => ref.read(foodDetailStateProvider.notifier).hitungGiziSerealTime(),
            child: const Text("Coba Lagi"),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // 🛠️ WIDGET STATE 3: REJECT (TIDAK ADA SHEET)
  // ==========================================
  Widget _buildRejectedOverlay(BuildContext context, dynamic data, ThemeData theme) {
    return Positioned(
      bottom: 50,
      left: 24,
      right: 24,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: theme.colorScheme.error.withOpacity(0.3)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 15,
              offset: const Offset(0, 5),
            )
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.no_meals, color: theme.colorScheme.error, size: 50),
            const SizedBox(height: 16),
            const Text(
              "Bukan Makanan Terdeteksi",
              style: TextStyle(
                fontFamily: 'SofiaPro',
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              data.recommendationText, // Penjelasan dari Gemini kenapa ditolak
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'SofiaPro',
                fontSize: 14,
                color: theme.colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.error,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text("Ambil Foto Ulang"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // 🛠️ WIDGET STATE 4: SUCCESS SHEET
  // ==========================================
  Widget _buildSuccessSheet(BuildContext context, ThemeData theme) {
    return DraggableScrollableSheet(
      initialChildSize: _minSheetSize,
      minChildSize: _minSheetSize,
      maxChildSize: _maxSheetSize,
      snap: true,
      snapSizes: const [_minSheetSize, _maxSheetSize],
      builder: (context, scrollController) {
        return Container(
          margin: const EdgeInsets.only(top: 10),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(36),
              topRight: Radius.circular(36),
            ),
            border: Border.all(
              color: theme.colorScheme.onSurface.withOpacity(0.08),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 15,
                spreadRadius: 1,
                offset: const Offset(0, -5),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.only(top: 16, bottom: 8),
                height: 5,
                width: 50,
                decoration: BoxDecoration(
                  color: theme.colorScheme.onSurface.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              Expanded(
                child: CustomScrollView(
                  controller: scrollController,
                  physics: const BouncingScrollPhysics(),
                  slivers: [
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20.0,
                        vertical: 24.0,
                      ),
                      sliver: SliverList(
                        delegate: SliverChildListDelegate([
                          const DetailTitleDesc(),
                          const SizedBox(height: 15),
                          const DetailNutritionGrid(),
                          const SizedBox(height: 30),
                          const DetailValidationCard(),
                          const SizedBox(height: 10),
                          const DetailTargetProfile(),
                          const SizedBox(height: 35),
                          _buildDoneButton(context, theme),
                          const SizedBox(height: 35),
                          const DetailUserIdentity(),
                        ]),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDoneButton(BuildContext context, ThemeData theme) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: () => Navigator.of(context).pop(),
        style: ElevatedButton.styleFrom(
          backgroundColor: theme.colorScheme.primary,
          foregroundColor: theme.colorScheme.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 0,
        ),
        child: const Text(
          'Selesai',
          style: TextStyle(
            fontFamily: 'SofiaPro',
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}