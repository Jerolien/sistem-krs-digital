import random
from app import app, db, Mahasiswa, MataKuliah, KRS

THN_AJAR = 2025
SEMESTER = "1"   # 1 = Ganjil, 2 = Genap, 3 = Pendek

with app.app_context():
    daftar_mahasiswa = Mahasiswa.query.all()
    daftar_matkul = MataKuliah.query.all()

    if not daftar_mahasiswa:
        print("Belum ada data Mahasiswa. Jalankan Mahasiswa.py dulu.")
        exit()
    if not daftar_matkul:
        print("Belum ada data MataKuliah. Jalankan MataKuliah.py dulu.")
        exit()

    total_masuk = 0

    for m in daftar_mahasiswa:
        jumlah_ambil = random.randint(3, 5)
        matkul_dipilih = random.sample(daftar_matkul, k=min(jumlah_ambil, len(daftar_matkul)))

        for mk in matkul_dipilih:
            sudah_ada = KRS.query.get((THN_AJAR, SEMESTER, m.nim, mk.kodemk))
            if sudah_ada is None:
                krs = KRS(
                    thn_ajar=THN_AJAR,
                    semester=SEMESTER,
                    nim=m.nim,
                    kodemk=mk.kodemk,
                )
                db.session.add(krs)
                total_masuk += 1

    db.session.commit()
    print(f"Selesai. {total_masuk} data KRS baru berhasil dimasukkan "
          f"(Tahun Ajar {THN_AJAR}, Semester {SEMESTER}).")
