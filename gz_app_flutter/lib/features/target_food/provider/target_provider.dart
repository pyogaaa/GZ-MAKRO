import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

// 📋 1. State model menampung Umur, Gender, dan Gambar Kamera
class TargetProfileState {
  final double age;
  final String gender;
  final bool isLoading;
  final File? capturedImage; // 👈 Tambahan variabel Gambar

  TargetProfileState({
    required this.age,
    required this.gender,
    this.isLoading = false,
    this.capturedImage, // Bersifat opsional (bisa null di awal)
  });

  TargetProfileState copyWith({
    double? age,
    String? gender,
    bool? isLoading,
    File? capturedImage,
  }) {
    return TargetProfileState(
      age: age ?? this.age,
      gender: gender ?? this.gender,
      isLoading: isLoading ?? this.isLoading,
      capturedImage: capturedImage ?? this.capturedImage, // 👈 Timpa gambar baru jika ada
    );
  }
}

// 🧠 2. Notifier pengatur logika bisnis Profil + Kamera
class TargetProfileNotifier extends StateNotifier<TargetProfileState> {
  TargetProfileNotifier()
      : super(TargetProfileState(age: 12.0, gender: 'Laki-laki'));

  void setAge(double age) {
    state = state.copyWith(age: age);
  }

  void setGender(String gender) {
    state = state.copyWith(gender: gender);
  }

  void setLoading(bool loading) {
    state = state.copyWith(isLoading: loading);
  }

  // 📸 Fungsi menyimpan gambar hasil jepretan kamera kustom ke state ini
  void setCapturedImage(File image) {
    state = state.copyWith(capturedImage: image);
  }

  // 🗑️ Fungsi reset gambar (jika anak mau foto ulang)
  void clearImage() {
    state = state.copyWith(capturedImage: null); // Memaksa null tidak bisa lewat copyWith biasa, buat objek baru
    
    // Cara alternatif reset kaku murni:
    state = TargetProfileState(
      age: state.age,
      gender: state.gender,
      isLoading: state.isLoading,
      capturedImage: null,
    );
  }
}

// 🚀 3. Provider Global (Data tidak autoDispose agar awet saat pindah halaman kamera ke halaman profil)
final targetProfileProvider =
    StateNotifierProvider<TargetProfileNotifier, TargetProfileState>((ref) {
  return TargetProfileNotifier();
});