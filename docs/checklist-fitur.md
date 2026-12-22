# Checklist Fitur & Pengembangan Web
**Proyek:** Sistem Informasi Administrasi Kegiatan dan Donasi Masjid Baiturrahman

---

## 1. Setup & Fondasi Proyek
- [x] Membuat repositori GitHub `administrasi-masjid-baiturrahman`
- [x] Menyusun struktur folder (`docs/`, `database/`, `src/`)
- [x] Menambahkan `.gitignore` dan `README.md`
- [x] Menyusun `database/schema.sql`
- [x] Menyusun `database/seed.sql`
- [ ] Menyiapkan kerangka proyek Laravel di `src/backend/` (atau struktur web yang dipilih)
- [ ] Menghubungkan aplikasi ke database MySQL dan menjalankan migrasi / import SQL

## 2. Halaman Publik / Jamaah (Tanpa Login)
- [ ] **Header & Navigasi:** Identitas/logo Masjid Baiturrahman serta tautan menu utama
- [ ] **Hero Section:** Ringkasan profil dan informasi umum masjid
- [ ] **Jadwal Kegiatan Terdekat:** Menampilkan maksimal 5 kegiatan berstatus `Terjadwal` mulai tanggal hari ini ke depan (nama kegiatan, tanggal, waktu, lokasi, tema, dan narasumber)
- [ ] **Informasi Donasi:** Menampilkan nama bank, nomor rekening, dan atas nama penerima donasi (serta info pendukung seperti QRIS bila tersedia)
- [ ] **Empty State:** Menampilkan pesan informatif jika data kegiatan atau informasi donasi belum tersedia

## 3. Autentikasi & Hak Akses
- [ ] Halaman **Login** dan mekanisme **Logout**
- [ ] Pembatasan akses (*role-based access*):
  - [ ] **DKM:** Kegiatan, Narasumber, Kepanitiaan, Laporan Kegiatan
  - [ ] **Bendahara:** Donasi, Pengeluaran, Laporan Keuangan
  - [ ] **Jamaah / Publik:** Hanya halaman informasi kegiatan dan donasi

## 4. Modul Admin DKM
- [ ] **Dashboard DKM:** Ringkasan data kegiatan dan administrasi
- [ ] **CRUD Kegiatan Masjid:** Tambah, lihat, ubah, hapus kegiatan (`nama_kegiatan`, `tanggal`, `waktu`, `lokasi`, `tema`, `deskripsi`, `status_kegiatan`) dengan notifikasi berhasil
- [ ] **CRUD Narasumber:** Tambah, lihat, ubah, hapus data narasumber (`nama`, `alamat`, `no_hp`, `keahlian`)
- [ ] **Penugasan Narasumber:** Menghubungkan narasumber yang sudah tercatat ke kegiatan
- [ ] **CRUD Kepanitiaan:** Tambah, lihat, ubah, hapus data panitia per kegiatan (`nama_panitia`, `jabatan`, `tugas`)
- [ ] **Laporan Kegiatan:** Filter rentang periode (`periode_awal` – `periode_akhir`), ringkasan jumlah panitia & narasumber unik, serta pesan jika data tidak tersedia

## 5. Modul Admin Bendahara
- [ ] **Dashboard Bendahara:** Kartu ringkasan total donasi, total pengeluaran, saldo, dan tabel transaksi terbaru
- [ ] **CRUD Donasi (Pemasukan):** Tambah, lihat, ubah, hapus data donasi (`tanggal`, `nominal`, `jenis_donasi`, `nama_donatur`, `keterangan`, `bukti_donasi`)
- [ ] **CRUD Pengeluaran:** Tambah, lihat, ubah, hapus data pengeluaran (`tanggal`, `nominal`, `jenis_pengeluaran`, `keterangan`, `bukti_pengeluaran`)
- [ ] **Laporan Keuangan:** Filter rentang periode, perhitungan otomatis total pemasukan, total pengeluaran, saldo, dan riwayat transaksi kronologis

## 6. Pengembangan Lanjutan (Hasil Testing)
- [ ] Grafik pemasukan dan pengeluaran pada halaman keuangan
- [ ] Tombol cepat **"Catat Pengeluaran"** di halaman keuangan
- [ ] Opsi privasi untuk menyembunyikan nama donatur saat ditampilkan atau dicetak di laporan
- [ ] Menghilangkan ikon tanda panah turun pada bagian pemasukan agar tampilan lebih sederhana
- [ ] Fitur pencarian pada data kegiatan, narasumber, dan kepanitiaan
- [ ] Notifikasi kegiatan terdekat di *dashboard* DKM
- [ ] Ekspor / cetak daftar panitia ke format PDF atau Excel