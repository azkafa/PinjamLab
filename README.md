# PinjamLab — Tugas 11

Prototipe lokal. Gunakan data fiktif. Hanya satu proses Flask, dengan dictionary di RAM. Perubahan hilang saat proses dimulai ulang. Frontend memakai fetch ke /api melalui asal yang sama. Tidak ada basis data atau akun AWS yang diperlukan untuk demo lokal.

## Windows PowerShell
Buka folder PinjamLab setelah ZIP diekstrak. Gunakan Python 3.11 atau 3.12.

```powershell
py -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe backend\test_api.py
.\.venv\Scripts\python.exe backend\app.py
```

## Linux atau macOS
```bash
python3 -m venv .venv
.venv/bin/python -m pip install -r requirements.txt
.venv/bin/python backend/test_api.py
.venv/bin/python backend/app.py
```

Buka http://127.0.0.1:5000 di browser. Kata sandi demo acak muncul di terminal saat aplikasi dijalankan. Gunakan PT01 untuk petugas, atau 001 dan 002 untuk mahasiswa. Akun baru dibuat lewat Daftar. Untuk berhenti, gunakan Ctrl+C.

## Alur demonstrasi

1. Masuk sebagai petugas. Dari 4 unit, A01 sedang dipinjam Dina dan 3 unit tersedia.
2. Pilih Peminjaman, Catat pinjaman, Rafi, Mikroskop A03. Isi tanggal lalu simpan. Periksa Dashboard. Dua unit kini dipinjam.
3. Ubah transaksi A03 menjadi Dikembalikan. Jumlah tersedia kembali menjadi tiga.
4. Coba hapus A01 dari Alat. Sistem menolak penghapusan karena riwayat pinjaman masih merujuk A01.
5. Keluar dan daftar dengan NIM baru. Masuk sebagai mahasiswa dan lihat menu Dashboard.

## Struktur

- frontend/ memuat HTML, CSS, dan JavaScript. Font utama Inter dengan cadangan Arial.
- backend/app.py memuat server HTTP, sesi, data awal dan API. Metode DELETE menggunakan badan JSON kosong {}.
- backend/test_api.py menguji 27 respons dalam proses terpisah dengan akun uji.
- scripts/cek-ec2.sh menampilkan informasi Linux tanpa membuat atau menghapus sumber daya. Di terminal Linux jalankan bash scripts/cek-ec2.sh dari folder proyek. Jika hanya skripnya yang disalin, gunakan bash cek-ec2.sh.
- requirements.txt mencantumkan dependensi utama. Variabel lingkungan opsional meliputi PORT, SECRET_KEY, DEMO_PASSWORD, STAFF_PASSWORD, dan HTTPS_ONLY (1 untuk cookie HTTPS). Jangan simpan kredensial di Git.

## Batasan

Server pengembangan ini hanya untuk localhost. Akses tulis memakai satu proses dengan kunci saat transaksi. Replika tidak berbagi dictionary. Arsitektur beberapa zona dalam laporan adalah usulan untuk demo baca. Praktik EC2 Tugas 11 hanya memerlukan Linux dan Bash. Jangan unggah .venv, berkas kunci, atau bukti identitas ke GitHub.
