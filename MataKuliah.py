from app import app, db, MataKuliah

data_matakuliah = [
    ("MK01", "Algoritma dan Pemrograman", 3, 450000),
    ("MK02", "Basis Data", 3, 450000),
    ("MK03", "Pemrograman Web", 3, 500000),
    ("MK04", "Analisis dan Perancangan Sistem", 3, 450000),
    ("MK05", "Struktur Data", 3, 450000),
    ("MK06", "Jaringan Komputer", 2, 400000),
    ("MK07", "Sistem Operasi", 3, 450000),
    ("MK08", "Pemrograman Berorientasi Objek", 3, 500000),
    ("MK09", "Rekayasa Perangkat Lunak", 3, 500000),
    ("MK10", "Statistika", 2, 400000),
    ("MK11", "Matematika Diskrit", 3, 450000),
    ("MK12", "Interaksi Manusia dan Komputer", 2, 400000),
    ("MK13", "Kecerdasan Buatan", 3, 500000),
    ("MK14", "Data Mining", 3, 500000),
    ("MK15", "Keamanan Sistem Informasi", 3, 450000),
    ("MK16", "Manajemen Proyek Sistem Informasi", 2, 400000),
    ("MK17", "Sistem Informasi Manajemen", 3, 450000),
    ("MK18", "Pemrograman Mobile", 3, 500000),
    ("MK19", "Cloud Computing", 2, 450000),
    ("MK20", "Etika Profesi TI", 2, 350000),
    ("MK21", "Bahasa Inggris Teknik", 2, 350000),
    ("MK22", "Kewirausahaan", 2, 350000),
    ("MK23", "Metodologi Penelitian", 2, 400000),
    ("MK24", "Praktikum Basis Data", 1, 300000),
    ("MK25", "Kerja Praktik", 3, 500000),
]

with app.app_context():
    total_masuk = 0
    for kodemk, namamk, sks, biaya in data_matakuliah:
        # skip kalau kodemk sudah ada, biar gak dobel kalau script dijalankan ulang
        if MataKuliah.query.get(kodemk) is None:
            mk = MataKuliah(kodemk=kodemk, namamk=namamk, sks=sks, biaya=biaya)
            db.session.add(mk)
            total_masuk += 1
    db.session.commit()
    print(f"Selesai. {total_masuk} data matakuliah baru berhasil dimasukkan.")
