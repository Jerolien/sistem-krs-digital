from flask import Flask, render_template, request, redirect, url_for, flash
from flask_sqlalchemy import SQLAlchemy


app = Flask(__name__)
app.secret_key = "2512510013"  


DB_USER = "root"
DB_PASSWORD = ""         
DB_HOST = "localhost"
DB_PORT = "3306"
DB_NAME = "db_uas_flask_project"   

app.config['SQLALCHEMY_DATABASE_URI'] = (
    f"mysql+pymysql://{DB_USER}:{DB_PASSWORD}@{DB_HOST}:{DB_PORT}/{DB_NAME}"
)
app.config['SQLALCHEMY_TRACK_MODIFICATIONS'] = False

db = SQLAlchemy(app)


class Mahasiswa(db.Model):
    __tablename__ = "mahasiswa"
    nim = db.Column(db.BigInteger, primary_key=True)
    nama = db.Column(db.String(100), nullable=False)
    jurusan = db.Column(db.String(50), nullable=False)
    fakultas = db.Column(db.String(50), nullable=False)


class MataKuliah(db.Model):
    __tablename__ = "matakuliah"
    kodemk = db.Column(db.String(4), primary_key=True)
    namamk = db.Column(db.String(100), nullable=False)
    sks = db.Column(db.Integer, nullable=False)
    biaya = db.Column(db.Numeric(12, 2), default=0)


class KRS(db.Model):
    __tablename__ = "krs"
    thn_ajar = db.Column(db.Integer, primary_key=True)
    semester = db.Column(db.String(4), primary_key=True)
    nim = db.Column(db.BigInteger, db.ForeignKey("mahasiswa.nim", ondelete="CASCADE"), primary_key=True)
    kodemk = db.Column(db.String(4), db.ForeignKey("matakuliah.kodemk", ondelete="CASCADE"), primary_key=True)

    mahasiswa = db.relationship("Mahasiswa", backref="krs_list")
    matakuliah = db.relationship("MataKuliah", backref="krs_list")


def label_semester(kode):
    daftar = {"1": "1 - Ganjil", "2": "2 - Genap", "3": "3 - Pendek"}
    return daftar.get(str(kode), str(kode))


@app.route("/")
def menu_utama():
    return render_template("menu_utama.html")


@app.route("/mahasiswa")
def mahasiswa_list():
    data = Mahasiswa.query.order_by(Mahasiswa.nim).all()
    return render_template("mahasiswa/daftar.html", data=data)


@app.route("/mahasiswa/tambah", methods=["GET", "POST"])
def mahasiswa_tambah():
    if request.method == "POST":
        m = Mahasiswa(
            nim=request.form["nim"],
            nama=request.form["nama"],
            jurusan=request.form["jurusan"],
            fakultas=request.form["fakultas"],
        )
        db.session.add(m)
        db.session.commit()
        flash("Data mahasiswa berhasil ditambahkan")
        return redirect(url_for("mahasiswa_list"))
    return render_template("mahasiswa/form.html", mode="tambah", data=None)


@app.route("/mahasiswa/edit/<int:nim>", methods=["GET", "POST"])
def mahasiswa_edit(nim):
    m = Mahasiswa.query.get_or_404(nim)
    if request.method == "POST":
        m.nama = request.form["nama"]
        m.jurusan = request.form["jurusan"]
        m.fakultas = request.form["fakultas"]
        db.session.commit()
        flash("Data mahasiswa berhasil diupdate")
        return redirect(url_for("mahasiswa_list"))
    return render_template("mahasiswa/form.html", mode="edit", data=m)


@app.route("/mahasiswa/hapus/<int:nim>")
def mahasiswa_hapus(nim):
    m = Mahasiswa.query.get_or_404(nim)
    db.session.delete(m)
    db.session.commit()
    flash("Data mahasiswa berhasil dihapus")
    return redirect(url_for("mahasiswa_list"))


@app.route("/matakuliah")
def matakuliah_list():
    data = MataKuliah.query.order_by(MataKuliah.kodemk).all()
    return render_template("matakuliah/daftar.html", data=data)


@app.route("/matakuliah/tambah", methods=["GET", "POST"])
def matakuliah_tambah():
    if request.method == "POST":
        mk = MataKuliah(
            kodemk=request.form["kodemk"],
            namamk=request.form["namamk"],
            sks=request.form["sks"],
            biaya=request.form["biaya"] or 0,
        )
        db.session.add(mk)
        db.session.commit()
        flash("Data matakuliah berhasil ditambahkan")
        return redirect(url_for("matakuliah_list"))
    return render_template("matakuliah/form.html", mode="tambah", data=None)


@app.route("/matakuliah/edit/<kodemk>", methods=["GET", "POST"])
def matakuliah_edit(kodemk):
    mk = MataKuliah.query.get_or_404(kodemk)
    if request.method == "POST":
        mk.namamk = request.form["namamk"]
        mk.sks = request.form["sks"]
        mk.biaya = request.form["biaya"] or 0
        db.session.commit()
        flash("Data matakuliah berhasil diupdate")
        return redirect(url_for("matakuliah_list"))
    return render_template("matakuliah/form.html", mode="edit", data=mk)


@app.route("/matakuliah/hapus/<kodemk>")
def matakuliah_hapus(kodemk):
    mk = MataKuliah.query.get_or_404(kodemk)
    db.session.delete(mk)
    db.session.commit()
    flash("Data matakuliah berhasil dihapus")
    return redirect(url_for("matakuliah_list"))


@app.route("/krs")
def krs_list():
    data = KRS.query.order_by(KRS.thn_ajar, KRS.semester, KRS.nim).all()
    total_sks = sum(k.matakuliah.sks for k in data)
    total_biaya = sum(float(k.matakuliah.biaya or 0) for k in data)
    return render_template(
        "krs/daftar.html", data=data, total_sks=total_sks,
        total_biaya=total_biaya, label_semester=label_semester
    )


@app.route("/krs/tambah", methods=["GET", "POST"])
def krs_tambah():
    if request.method == "POST":
        try:
            k = KRS(
                thn_ajar=request.form["thn_ajar"],
                semester=request.form["semester"],
                nim=request.form["nim"],
                kodemk=request.form["kodemk"],
            )
            db.session.add(k)
            db.session.commit()
            flash("Data KRS berhasil disimpan")
        except Exception:
            db.session.rollback()
            flash("Data KRS gagal disimpan. Kombinasi mungkin sudah ada")
        return redirect(url_for("krs_list"))

    mahasiswa = Mahasiswa.query.order_by(Mahasiswa.nama).all()
    matakuliah = MataKuliah.query.order_by(MataKuliah.kodemk).all()
    return render_template(
        "krs/form.html", mode="tambah", data=None,
        mahasiswa=mahasiswa, matakuliah=matakuliah
    )


@app.route("/krs/edit/<int:thn_ajar>/<semester>/<int:nim>/<kodemk>", methods=["GET", "POST"])
def krs_edit(thn_ajar, semester, nim, kodemk):
    k = KRS.query.get_or_404((thn_ajar, semester, nim, kodemk))
    if request.method == "POST":
        try:
            k.thn_ajar = request.form["thn_ajar"]
            k.semester = request.form["semester"]
            k.nim = request.form["nim"]
            k.kodemk = request.form["kodemk"]
            db.session.commit()
            flash("Data KRS berhasil diupdate")
        except Exception:
            db.session.rollback()
            flash("Data KRS gagal diupdate. Kombinasi mungkin sudah ada")
        return redirect(url_for("krs_list"))

    mahasiswa = Mahasiswa.query.order_by(Mahasiswa.nama).all()
    matakuliah = MataKuliah.query.order_by(MataKuliah.kodemk).all()
    return render_template(
        "krs/form.html", mode="edit", data=k,
        mahasiswa=mahasiswa, matakuliah=matakuliah
    )


@app.route("/krs/hapus/<int:thn_ajar>/<semester>/<int:nim>/<kodemk>")
def krs_hapus(thn_ajar, semester, nim, kodemk):
    k = KRS.query.get_or_404((thn_ajar, semester, nim, kodemk))
    db.session.delete(k)
    db.session.commit()
    flash("Data KRS berhasil dihapus")
    return redirect(url_for("krs_list"))


if __name__ == "__main__":
    with app.app_context():
        db.create_all()
    app.run(debug=True, port=5000)
