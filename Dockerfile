# Gunakan image Python 3.9
FROM python:3.9-slim

# Tetapkan folder kerja di dalam container
WORKDIR /app

# Salin file requirements dulu
COPY requirements.txt .

# Instal semua library dari requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

# Salin semua file proyek Anda (api_real.py, .h5, .json)
COPY . .

# Perintah untuk menjalankan server Gunicorn
# Hugging Face akan otomatis memberikan $PORT
CMD ["gunicorn", "api_real:app", "--bind", "0.0.0.0:$PORT"]
