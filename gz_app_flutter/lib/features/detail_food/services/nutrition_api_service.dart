import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import '../models/nutrition_result_model.dart';

class NutritionApiService {
  // 👈 Ganti dengan IP Laptopmu (misal: 192.168.1.10)
  // Jangan gunakan 127.0.0.1 jika mengetes lewat HP fisik.
  final String _baseUrl = "http://10.0.2.2:8000/api/hitung-gizi";

  Future<NutritionResultModel> hitungGiziDinamis({
    required XFile imageFile,
    required String berat,
    required String usia,
    required String gender,
  }) async {
    try {
      final request = http.MultipartRequest('POST', Uri.parse(_baseUrl));

      // 1. Masukkan File Gambar
      request.files.add(
        await http.MultipartFile.fromPath('file', imageFile.path),
      );

      // 2. Masukkan Data Form Dinamis (Metadata IoT)
      request.fields['berat'] = berat;
      request.fields['usia'] = usia;
      request.fields['gender'] = gender;

      // 3. Kirim ke Python FastAPI
      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        final Map<String, dynamic> resultJson = json.decode(response.body);
        
        // 4. Konversi Dictionary Python ke Class Model Dart
        return NutritionResultModel.fromJson(resultJson);
      } else {
        throw Exception("Gagal API: ${response.statusCode} - ${response.body}");
      }
    } catch (e) {
      throw Exception("Terjadi kesalahan koneksi API: $e");
    }
  }
}