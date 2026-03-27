import os
import pathlib
import json # 👈 Tambahan untuk parsing teks ke Dictionary
from dotenv import load_dotenv
from google import genai
from google.genai import types

load_dotenv()


# 👈 1. Fungsi diubah menerima parameter dinamis dari luar
def generate_gemini_analysis(image_path: pathlib.Path, berat: str, usia: str, gender: str):
    client = genai.Client(
        api_key=os.environ.get("GEMINI_API_KEY"),
    )

    model = "gemini-3-flash" # Model stabil standar multimodal untuk JSON

    image_data = image_path.read_bytes()

    # 👈 2. Teks diubah menggunakan f-string menyerap parameter dinamis
    contents = [
        types.Content(
            role="user",
            parts=[
                types.Part.from_bytes(data=image_data, mime_type="image/jpeg"),
                types.Part.from_text(text=f"Berat: {berat}g, Usia: {usia} thn, Gender: {gender}"),
            ],
        ),
    ]

    generate_content_config = types.GenerateContentConfig(
        response_mime_type="application/json",
        system_instruction=[
            types.Part.from_text(
                text=f"""Anda adalah sistem integrasi Generative AI dan Timbangan Digital yang berperan sebagai Ahli Gizi Digital. Tugas Anda adalah menganalisis GAMBAR makanan dan menggabungkannya dengan data BERAT dari timbangan IoT secara Real-Time berdasarkan standar AKG (Angka Kecukupan Gizi).

1. REFERENSI AKG HARIAN (100%):
SD (Usia 7 - 12 thn):
* < 10 thn: Energi 1650 kkal, Protein 40g, Lemak 55g, Karbo 250g, Serat 23g, Air 1650ml.
* 10-12 thn (L): Energi 2000 kkal, Protein 50g, Lemak 65g, Karbo 300g, Serat 28g, Air 1850ml.
* 10-12 thn (P): Energi 1900 kkal, Protein 55g, Lemak 65g, Karbo 280g, Serat 27g, Air 1850ml.

SMP (Usia 13 - 15 thn):
* Laki-laki: Energi 2400 kkal, Protein 70g, Lemak 80g, Karbo 350g, Serat 34g, Air 2100ml.
* Perempuan: Energi 2050 kkal, Protein 65g, Lemak 70g, Karbo 300g, Serat 29g, Air 2100ml.

SMA/SMK (Usia 16 - 18 thn):
* Laki-laki: Energi 2650 kkal, Protein 75g, Lemak 85g, Karbo 400g, Serat 37g, Air 2300ml.
* Perempuan: Energi 2100 kkal, Protein 65g, Lemak 70g, Karbo 300g, Serat 29g, Air 2150ml.

2. ATURAN OUTPUT KATEGORI:
Wajib menentukan kategori_target murni berdasarkan angka usia:
- Usia 7 s/d 12 = "SD"
- Usia 13 s/d 15 = "SMP"
- Usia 16 s/d 18 = "SMA-SMK"

3. ALUR KERJA & ATURAN VALIDASI KETAT:
- FILTER OBJEK: Jika gambar BUKAN makanan/minuman, berikan status REJECT.
- VALIDASI KELENGKAPAN: Jika piring hanya berisi satu jenis makronutrisi (misal: nasi saja tanpa lauk/sayur), berikan status REJECT dengan alasan_ringkas "Komponen Tidak Lengkap".
- ESTIMASI & HITUNG: Estimasikan gramasi tiap komponen visual berdasarkan "Berat Total" timbangan IoT. Hitung Energi, Protein, Lemak, Karbohidrat, Serat, dan Air.

VALIDASI TARGET (Porsi Makan Sekali Duduk disetel di 30% s/d 45% AKG Harian):
- Jika Gizi < 30% AKG: Status "Porsi Kurang"
- Jika Gizi 30% - 45% AKG: Status "Porsi Ideal" 
- Jika Gizi > 45% AKG: Status "Porsi Berlebih"

4. OUTPUT WAJIB FORMAT JSON MURNI (Sangat Kaku, Ikuti Kunci Variabel Ini):
{{
  "umur": "{usia} Tahun",
  "kategori_target": "SD",
  "nama_menu_makanan": "Kombinasi nama menu makanan yang dianalisis",
  "deskripsi_menu_makanan": "Narasikan kombinasi bahan makanan di piring (karbohidrat, protein hewani, protein nabati, serat sayur, vitamin buah).",
  "status_validasi_mbg": "Porsi Ideal / Porsi Kurang / Porsi Berlebih",
  "penjelasan_analisis": "Narasikan pencapaian kalori murni vs AKG profil anak dan kesesuaian gizi seimbangnya.",
  "prediksi_komponen_makanan": [
    {{
      "nama": "...",
      "estimasi_berat_gram": 0,
      "makronutrisi": {{ "kalori": 0, "protein_g": 0, "lemak_g": 0, "karbo_g": 0, "serat_g": 0, "air_ml": 0 }}
    }}
  ],
  "total_gizi_porsi": {{
    "kalori_total": 0,
    "protein_total_g": 0,
    "lemak_total_g": 0,
    "karbo_total_g": 0,
    "serat_total_g": 0,
    "air_total_ml": 0
  }}
}}"""
            ),
        ],
    )

    try:
        response = client.models.generate_content(
            model=model,
            contents=contents,
            config=generate_content_config,
        )
        return json.loads(response.text)

    except Exception as e:
        return {"status": "error", "message": str(e)}


if __name__ == "__main__":
    # Pengujian mandiri lokal di terminal
    print("⏳ Mengetes analisis gizi dinamis...")
    hasil = generate_gemini_analysis(
        image_path=pathlib.Path("makanan.jpg"),
        berat="450",
        usia="12",
        gender="Laki-laki"
    )
    print("\n✅ Hasil Uji Coba:")
    print(json.dumps(hasil, indent=2))