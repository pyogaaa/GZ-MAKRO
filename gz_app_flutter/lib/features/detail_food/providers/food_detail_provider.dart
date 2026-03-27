import 'dart:convert';
import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:image_picker/image_picker.dart';

import '../../camera/provider/camera_provider.dart';
import '../../target_food/provider/target_provider.dart';
import '../services/nutrition_api_service.dart'; 

// 📋 1. MODEL DATA UNTUK MENAMPUNG SEMUA INFORMASI MAKANAN DI UI
class FoodDetailState {
  final String title;
  final String description;
  final String calories;
  final String protein;
  final String fat;
  final String carbs;
  final String serat;
  final String air;
  final String analysisStatus;
  final String analysisText;
  final String recommendationText;
  final String targetAge;
  final String targetGender;
  final String targetReason;
  final String userName;
  final String userRole;

  FoodDetailState({
    required this.title,
    required this.description,
    required this.calories,
    required this.protein,
    required this.fat,
    required this.carbs,
    required this.serat,
    required this.air,
    required this.analysisStatus,
    required this.analysisText,
    required this.recommendationText,
    required this.targetAge,
    required this.targetGender,
    required this.targetReason,
    required this.userName,
    required this.userRole,
  });
}

// 🧠 2. NOTIFIER (LOGIKA TEMBAK API DAN PEMETAAN DATA)
class FoodDetailNotifier extends StateNotifier<AsyncValue<FoodDetailState>> {
  final Ref ref;
  final NutritionApiService _apiService = NutritionApiService(); 

  FoodDetailNotifier(this.ref) : super(const AsyncValue.loading());

  Future<void> hitungGiziSerealTime() async {
    state = const AsyncValue.loading();
    try {
      // 📥 1. Ambil data Gambar dari Kamera
      final cameraState = ref.read(cameraScreenProvider);
      final File? imageFile = cameraState.capturedImage;

      if (imageFile == null) {
        throw Exception("Gambar tidak ditemukan! Silakan ambil foto piring terlebih dahulu.");
      }

      // 📥 2. Ambil data Usia & Gender dari Profil
      final profileState = ref.read(targetProfileProvider);
      final String usiaStr = profileState.age.toInt().toString();
      final String genderStr = profileState.gender;

      const String beratIoT = "450";

      // 📡 4. Eksekusi Tembak API FastAPI Python
      final response = await _apiService.hitungGiziDinamis(
        imageFile: XFile(imageFile.path),
        berat: beratIoT,
        usia: usiaStr,
        gender: genderStr,
      );

      // 🎯 5. Petakan Balikan Class Model API ke UI State (DIKOREKSI AGAR SINKRON DENGAN MODEL)
      state = AsyncValue.data(
        FoodDetailState(
          title: response.namaMenuMakanan,
          description: response.deskripsiMenuMakanan,
          calories: "${response.totalGizi.kaloriTotal} kkal",
          protein: "${response.totalGizi.proteinTotal}g protein",
          fat: "${response.totalGizi.lemakTotal}g lemak",
          carbs: "${response.totalGizi.karboTotal}g karbo",
          serat: "${response.totalGizi.seratTotal}g serat", // 👈 Diperbaiki
          air: "${response.totalGizi.airTotal}ml air",       // 👈 Diperbaiki
          analysisStatus: response.statusValidasi,           // 👈 Diperbaiki
          analysisText: response.alasanRingkas,              // 👈 Diperbaiki
          recommendationText: response.penjelasanAnalisis,
          targetAge: "$usiaStr Tahun (${response.kategoriTarget})",
          targetGender: genderStr,
          targetReason: "Dianalisis kaku berdasarkan porsi makanan timbangan digital ${beratIoT}g dan data AKG standar medis.",
          userName: 'Yoga Pratama',
          userRole: 'Dapur MBG',
        ),
      );
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
      print("❌ Terjadi Error saat tembak API: $e");
    }
  }
}

final foodDetailStateProvider =
    StateNotifierProvider<FoodDetailNotifier, AsyncValue<FoodDetailState>>((ref) {
  return FoodDetailNotifier(ref);
});