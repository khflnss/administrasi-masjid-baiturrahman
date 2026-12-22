# Sistem Informasi Administrasi Kegiatan dan Donasi Masjid Baiturrahman

Repositori ini berisi dokumen analisis dan perancangan serta pengembangan aplikasi web **Sistem Informasi Administrasi Kegiatan dan Donasi Masjid Baiturrahman** (Jl. RE Martadinata No. 9, Cipayung, Kec. Ciputat, Kota Tangerang Selatan)[cite: 3, 9].

## Ringkasan Sistem
Sistem berbasis web ini dirancang untuk mendigitalisasi pencatatan kegiatan, kepanitiaan, penugasan narasumber, donasi, pengeluaran, serta pelaporan secara terpusat, sekaligus menyediakan akses informasi jadwal kegiatan dan rekening donasi bagi jamaah/publik[cite: 3, 16, 17, 22].

### Peran & Fitur Utama
* **DKM:** Mengelola data kegiatan masjid (CRUD), data narasumber (CRUD), data kepanitiaan (CRUD), dan menghasilkan laporan kegiatan berdasarkan periode[cite: 16, 17, 22].
* **Bendahara:** Mengelola data donasi/pemasukan (CRUD), data pengeluaran (CRUD), dan menghasilkan laporan keuangan berdasarkan periode[cite: 16, 17, 22, 77].
* **Jamaah / Publik:** Melihat informasi jadwal kegiatan terdekat beserta detailnya dan melihat informasi rekening donasi masjid[cite: 17, 24, 72, 74].

## Rencana Arsitektur & Teknologi
* **Arsitektur:** *Three-Tier Architecture* (*Presentation Layer*, *Application/Business Logic Layer*, dan *Data Layer*)[cite: 81]
* **Backend / Logic:** Laravel (PHP)[cite: 81]
* **Database:** MySQL[cite: 81]

## Struktur Repositori
```text
.
├── docs/
│   ├── analysis/
│   └── design/
├── database/
│   ├── schema.sql
│   └── seed.sql
├── src/
│   ├── frontend/
│   └── backend/
├── .gitignore
└── README.md