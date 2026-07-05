# Sistem KRS Digital

Aplikasi manajemen data akademik (Mahasiswa, Matakuliah, dan KRS) berbasis web,
dibuat menggunakan **Flask** dan **MySQL** dengan ORM **SQLAlchemy**.

Dibuat untuk memenuhi Tugas UAS mata kuliah Python Tingkat Lanjut S3.

## Fitur
- CRUD Data Mahasiswa
- CRUD Data Matakuliah
- CRUD Data KRS (Kartu Rencana Studi) dengan relasi ke Mahasiswa & Matakuliah
- Perhitungan otomatis total SKS dan total biaya per data KRS

## Tech Stack
- Python 3 + Flask
- Flask-SQLAlchemy (ORM)
- MySQL (PyMySQL sebagai driver)
- Bootstrap 5 (tampilan)

## Struktur Project
```
├── app.py                # Aplikasi utama (model, route, konfigurasi)
├── Mahasiswa.py           # Script isi data contoh Mahasiswa
├── MataKuliah.py           # Script isi data contoh Matakuliah
├── seed_krs.py            # Script isi data contoh KRS (acak)
├── requirements.txt       # Daftar library yang dibutuhkan
├── db_uas_flask_project.sql  # Dump database (opsional, buat import cepat)
└── templates/             # Semua file HTML (Jinja2)
    ├── base.html
    ├── menu_utama.html
    ├── mahasiswa/
    ├── matakuliah/
    └── krs/
```

## Cara Menjalankan

### 1. Clone repository ini
```bash
git clone <link-repo-ini>
cd <nama-folder-repo>
```

### 2. Buat virtual environment (opsional tapi disarankan)
```bash
python -m venv venv
venv\Scripts\activate      # Windows
source venv/bin/activate   # Mac/Linux
```

### 3. Install dependency
```bash
pip install -r requirements.txt
```

### 4. Siapkan Database MySQL
Buat database baru bernama `db_uas_flask_project`:
```sql
CREATE DATABASE db_uas_flask_project;
```

**Opsi cepat:** import langsung file `db_uas_flask_project.sql` yang sudah disertakan
(lewat phpMyAdmin → Import) supaya data contoh langsung tersedia.

### 5. Sesuaikan koneksi database
Buka `app.py`, cek bagian konfigurasi berikut dan sesuaikan jika perlu
(default sudah cocok untuk instalasi XAMPP/Laragon standar):
```python
DB_USER = "root"
DB_PASSWORD = ""
DB_HOST = "localhost"
DB_PORT = "3306"
DB_NAME = "db_uas_flask_project"
```

### 6. Jalankan aplikasi
```bash
python app.py
```
Buka browser ke **http://127.0.0.1:5000**

### 7. (Opsional) Isi data contoh
Jika tidak meng-import file `.sql`, isi data contoh dengan menjalankan:
```bash
python Mahasiswa.py
python MataKuliah.py
python seed_krs.py
```

## Catatan
Primary key tabel KRS merupakan gabungan dari `thn_ajar`, `semester`, `nim`, dan `kodemk`,
sehingga satu mahasiswa dapat mengambil banyak matakuliah pada tahun ajar/semester yang sama.

---
Dibuat oleh Matthew Henshel Hiroshi — NIM 2512510013
