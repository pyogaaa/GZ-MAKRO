class NutritionResultModel {
  final String umur;
  final String kategoriTarget;
  final String namaMenuMakanan;
  final String deskripsiMenuMakanan;
  final String statusValidasi; // 👈 Menampung status_validasi_mbg
  final String alasanRingkas;
  final String penjelasanAnalisis;
  final TotalGiziPorsi totalGizi;

  NutritionResultModel({
    required this.umur,
    required this.kategoriTarget,
    required this.namaMenuMakanan,
    required this.deskripsiMenuMakanan,
    required this.statusValidasi,
    required this.alasanRingkas,
    required this.penjelasanAnalisis,
    required this.totalGizi,
  });

  factory NutritionResultModel.fromJson(Map<String, dynamic> json) {
    return NutritionResultModel(
      umur: json['umur'] ?? "",
      kategoriTarget: json['kategori_target'] ?? "",
      namaMenuMakanan: json['nama_menu_makanan'] ?? "",
      deskripsiMenuMakanan: json['deskripsi_menu_makanan'] ?? "",
      statusValidasi: json['status_validasi_mbg'] ?? "", // 👈 Diubah membaca 'status_validasi_mbg' milik python
      alasanRingkas: json['alasan_ringkas'] ?? "",
      penjelasanAnalisis: json['penjelasan_analisis'] ?? "",
      totalGizi: TotalGiziPorsi.fromJson(json['total_gizi_porsi']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'umur': umur,
      'kategori_target': kategoriTarget,
      'nama_menu_makanan': namaMenuMakanan,
      'deskripsi_menu_makanan': deskripsiMenuMakanan,
      'status_validasi_mbg': statusValidasi,
      'alasan_ringkas': alasanRingkas,
      'penjelasan_analisis': penjelasanAnalisis,
      'total_gizi_porsi': totalGizi.toJson(),
    };
  }
}

class TotalGiziPorsi {
  final double kaloriTotal;
  final double proteinTotal;
  final double lemakTotal;
  final double karboTotal;
  final double seratTotal;
  final double airTotal;

  TotalGiziPorsi({
    required this.kaloriTotal,
    required this.proteinTotal,
    required this.lemakTotal,
    required this.karboTotal,
    required this.seratTotal,
    required this.airTotal,
  });

  factory TotalGiziPorsi.fromJson(Map<String, dynamic> json) {
    // 🛡️ Pengaman kaku: num.toDouble() menjaga Flutter tidak crash jika Python melempar data int (bukan double)
    return TotalGiziPorsi(
      kaloriTotal: (json['kalori_total'] as num?)?.toDouble() ?? 0.0,
      proteinTotal: (json['protein_total_g'] as num?)?.toDouble() ?? 0.0,
      lemakTotal: (json['lemak_total_g'] as num?)?.toDouble() ?? 0.0,
      karboTotal: (json['karbo_total_g'] as num?)?.toDouble() ?? 0.0,
      seratTotal: (json['serat_total_g'] as num?)?.toDouble() ?? 0.0,
      airTotal: (json['air_total_ml'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'kalori_total': kaloriTotal,
      'protein_total_g': proteinTotal,
      'lemak_total_g': lemakTotal,
      'karbo_total_g': karboTotal,
      'serat_total_g': seratTotal,
      'air_total_ml': airTotal,
    };
  }
}