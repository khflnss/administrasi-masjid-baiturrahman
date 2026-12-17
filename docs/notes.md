### 1. Halaman Publik / Jamaah (Tanpa Login)

* **Halaman Utama (*Landing Page*)**
* *Header* dengan identitas/logo Masjid Baiturrahman dan menu navigasi
* *Hero/banner* informasi umum masjid dan ringkasan singkat profil
* Bagian **Jadwal Kegiatan Terdekat** yang menampilkan kegiatan berstatus `Terjadwal` pada tanggal mulai hari ini ke depan, lengkap dengan nama kegiatan, tanggal, waktu, lokasi, tema, dan nama narasumber


* **Halaman / Bagian Informasi Donasi**
* Menampilkan informasi rekening donasi resmi masjid (nama bank, nomor rekening, atas nama penerima) beserta informasi pendukung donasi (seperti kanal QRIS/donasi jika tersedia)
* Menampilkan pesan informatif apabila data kegiatan atau informasi donasi belum tersedia



---

### 2. Autentikasi & Hak Akses (*Role-Based Access*)

* **Login & Logout**
* Halaman login dan mekanisme *logout* agar fitur manajemen data dan laporan hanya dapat diakses pengguna terautentikasi


* **Pembatasan Peran (*Role*)**
* **DKM:** Mengelola kegiatan, narasumber, kepanitiaan, dan laporan kegiatan
* **Bendahara:** Mengelola donasi, pengeluaran, dan laporan keuangan
* **Jamaah / Publik:** Hanya melihat informasi kegiatan dan informasi donasi yang dipublikasikan



---

### 3. Modul & Fitur Admin DKM

* **Dashboard DKM**
* Ringkasan informasi kegiatan dan administrasi
* *Enhancement* dari hasil *testing*: notifikasi kegiatan terdekat untuk membantu persiapan agenda


* **Manajemen Kegiatan Masjid (CRUD)**
* Tambah, lihat, ubah, dan hapus data kegiatan (`nama_kegiatan`, `tanggal`, `waktu`, `lokasi`, `tema`, `deskripsi`, `status_kegiatan`) dengan notifikasi konfirmasi berhasil serta pembatalan aksi
* Penugasan narasumber pada kegiatan (menghubungkan kegiatan dan narasumber yang tercatat)


* **Manajemen Narasumber (CRUD)**
* Tambah, lihat, ubah, dan hapus data narasumber (`nama`, `alamat`, `no_hp`, `keahlian`) beserta riwayat/penugasannya


* **Manajemen Kepanitiaan (CRUD)**
* Tambah, lihat, ubah, dan hapus data panitia per kegiatan (`nama_panitia`, `jabatan`, `tugas`)


* **Laporan Kegiatan**
* Filter berdasarkan rentang periode tanggal (`periode_awal` dan `periode_akhir`)
* Menampilkan daftar kegiatan pada periode terpilih, jumlah panitia, jumlah narasumber unik, serta pesan jika data tidak tersedia



---

### 4. Modul & Fitur Admin Bendahara

* **Dashboard Bendahara**
* Kartu ringkasan total donasi/pemasukan, total pengeluaran, saldo/ringkasan transaksi, dan tabel transaksi terbaru


* **Manajemen Data Donasi / Pemasukan (CRUD)**
* Tambah, lihat, ubah, dan hapus data donasi (`tanggal`, `nominal`, `jenis_donasi`, `nama_donatur`, `keterangan`, `bukti_donasi`, serta keterkaitan kegiatan bila ada)


* **Manajemen Data Pengeluaran (CRUD)**
* Tambah, lihat, ubah, dan hapus data pengeluaran operasional maupun kegiatan (`tanggal`, `nominal`, `jenis_pengeluaran`, `keterangan`, `bukti_pengeluaran`)


* **Laporan Keuangan**
* Filter berdasarkan rentang periode tanggal
* Menghitung total pemasukan (`SUM` donasi), total pengeluaran (`SUM` pengeluaran), saldo, dan gabungan riwayat transaksi secara kronologis beserta pesan jika data tidak tersedia



---

### 5. Pengembangan Lanjutan (Hasil *Testing* & Masukan Pengguna)

* **Visualisasi & Kenyamanan Keuangan**
* Grafik pemasukan dan pengeluaran pada halaman keuangan
* Tombol cepat **"Catat Pengeluaran"** di halaman keuangan
* Opsi privasi untuk menyembunyikan nama donatur saat ditampilkan atau dicetak pada laporan
* Penyederhanaan tampilan dengan menghilangkan ikon tanda panah turun pada bagian pemasukan yang dinilai kurang diperlukan


* **Pencarian & Ekspor Dokumen**
* Fitur pencarian data pada kegiatan, narasumber, dan kepanitiaan
* Fitur cetak atau unduh daftar panitia dalam format PDF maupun Excel


* **Catatan Integrasi Otomatis**
* Sinkronisasi otomatis mutasi rekening bank atau *e-wallet* belum tersedia pada tahap awal sehingga pencatatan transaksi tetap dilakukan melalui input data oleh Bendahara.