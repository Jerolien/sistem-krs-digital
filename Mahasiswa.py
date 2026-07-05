from app import app, db, Mahasiswa

jurusan_list = ["Sistem Informasi", "Informatika", "Teknik Komputer"]
fakultas = "Teknologi Informasi"

nama_list = [
    "Matthew Henshel Hiroshi",
    "Andi Saputra", "Siti Aminah", "Budi Santoso", "Rangga Pratama",
    "Dewi Lestari", "Fajar Nugroho", "Rian Maulana", "Sinta Wulandari",
    "Yoga Pradana", "Nadia Ramadhani", "Bagus Setiawan", "Putri Amelia",
    "Ilham Firmansyah", "Kevin Alamsyah", "Salsabila Putri", "Reza Aditya",
    "Melati Anggraini", "Dimas Prasetyo", "Aulia Rahma", "Fikri Ramadhan",
    "Intan Permata", "Hafiz Ardiansyah", "Clara Angelina", "Wahyu Hidayat",
    "Zahra Kirana", "Adit Nugraha", "Cindy Oktaviani", "Gilang Ramadhan",
    "Vina Marlina", "Rizky Febrian", "Tasya Amanda", "Farhan Maulidan",
    "Anisa Rahmawati", "Bayu Kurniawan", "Devi Safitri", "Eka Putra",
    "Gita Savitri", "Hendra Gunawan", "Indah Permatasari", "Joko Susilo",
    "Karin Novita", "Lutfi Hakim", "Mega Silvia", "Nanda Pratiwi",
    "Oscar Winata", "Prita Handayani", "Qori Fadillah", "Sandi Wijaya",
    "Tania Puspita",
]

with app.app_context():
    total_masuk = 0
    nim_awal = 2512510013

    for i, nama in enumerate(nama_list):
        if nama == "Matthew Henshel Hiroshi":
            nim = 2512510013
            jurusan = "Sistem Informasi"
        else:
            nim = nim_awal + i
            jurusan = jurusan_list[i % len(jurusan_list)]

        if Mahasiswa.query.get(nim) is None:
            m = Mahasiswa(nim=nim, nama=nama, jurusan=jurusan, fakultas=fakultas)
            db.session.add(m)
            total_masuk += 1

    db.session.commit()
    print(f"Selesai. {total_masuk} data mahasiswa baru berhasil dimasukkan.")
