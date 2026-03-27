import shutil
import pathlib
import time # 👈 Tambahan untuk nama file unik
from fastapi import FastAPI, File, UploadFile, Form
from fastapi.responses import JSONResponse
import uvicorn

from gizi_mbg import generate_gemini_analysis

app = FastAPI(
    title="Ahli Gizi Digital",
    description="API untuk integrasi Generative AI dan sensor berat Load Cell.",
    version="1.0.0"
)

@app.post("/api/hitung-gizi")
async def hitung_gizi(
    usia: str = Form(...),
    gender: str = Form(...),
    berat: str = Form(...),
    file: UploadFile = File(...)
):
    try:
        # 📁 Buat folder temp jika belum ada
        temp_dir = pathlib.Path("temp_images")
        temp_dir.mkdir(exist_ok=True)

        # 🕒 1. Berikan nama unik menggunakan timestamp agar tidak tabrakan kaku
        timestamp = int(time.time())
        temp_image_path = temp_dir / f"temp_{timestamp}.jpg"

        with open(temp_image_path, "wb") as buffer:
            shutil.copyfileobj(file.file, buffer)

        # 🧠 2. Oper data dinamis tersebut ke Gemini API
        hasil_analisis_dict = generate_gemini_analysis(
            image_path=temp_image_path,
            berat=berat,
            usia=usia,
            gender=gender
        )

        # 🗑️ 3. Hapus file sementara setelah selesai diproses Gemini (agar penyimpanan tidak bengkak)
        if temp_image_path.exists():
            temp_image_path.unlink()

        return JSONResponse(content=hasil_analisis_dict)

    except Exception as e:
        return JSONResponse(
            status_code=500, 
            content={"status": "error", "message": f"Kesalahan Server Internal: {str(e)}"}
        )

if __name__ == "__main__":
    uvicorn.run(app, host="0.0.0.0", port=8000)