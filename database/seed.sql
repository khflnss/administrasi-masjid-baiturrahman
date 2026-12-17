-- Initial Seed Data: Sistem Informasi Administrasi Kegiatan dan Donasi Masjid Baiturrahman
-- Sumber acuan: Bagian E. Isi Tabel Data Entry pada dokumen analisis & perancangan

USE administrasi_masjid_baiturrahman;

-- 1. Data Awal DKM & Bendahara (ganti hash/password sebelum dipakai di lingkungan produksi)
INSERT INTO dkms (id_dkm, nama, username, password) VALUES
(1, 'M. Sya''ban (Wakil Ketua 1)', 'dkm_baiturrahman', '$2y$12$examplehashfordkmaccount000000000000000000000000000')
ON DUPLICATE KEY UPDATE nama = VALUES(nama);

INSERT INTO bendaharas (id_bendahara, nama, username, password) VALUES
(1, 'Ridwan Faisal', 'bendahara_baiturrahman', '$2y$12$examplehashforbendahara000000000000000000000000000')
ON DUPLICATE KEY UPDATE nama = VALUES(nama);

-- 2. Data Narasumber / Penceramah / Petugas Ibadah
INSERT INTO narasumbers (id_narasumber, nama, alamat, no_hp, keahlian) VALUES
(1, 'Ust. Abdullah Syafi''i', NULL, NULL, 'Khotib & Imam Sholat Jumat'),
(2, 'Ust. Abdullah H.N.', NULL, NULL, 'Khotib & Imam Sholat Jumat'),
(3, 'Ust. Syafei bin H. Ishaq, S.Pd.', NULL, NULL, 'Khotib & Imam Sholat Jumat'),
(4, 'Ust. Fahrulroji Darussamin', NULL, NULL, 'Khotib & Imam Sholat Jumat'),
(5, 'Ust. Jeje Fauzi, S.H.', NULL, NULL, 'Khotib & Imam Sholat Jumat'),
(6, 'Ust. H. Madrofiq', NULL, NULL, 'Khotib & Imam Sholat Jumat'),
(7, 'Ust. Munawar', NULL, NULL, 'Penceramah & Imam Tarawih'),
(8, 'Ust. Anjang', NULL, NULL, 'Penceramah & Imam Tarawih'),
(9, 'Bpk. Dalih', NULL, NULL, 'Penceramah & Imam Tarawih')
ON DUPLICATE KEY UPDATE nama = VALUES(nama), keahlian = VALUES(keahlian);

-- 3. Data Kegiatan (Jadwal Sholat Jumat 2026, Sholat Tarawih 2026 & Kegiatan Masjid)
INSERT INTO kegiatans (id_kegiatan, id_dkm, nama_kegiatan, tanggal, waktu, lokasi, tema, deskripsi, status_kegiatan) VALUES
(1, 1, 'Sholat Jumat (J26-001)', '2026-01-02', '12:00:00', 'Masjid Baiturrahman', 'Ibadah Jumat Rutin', 'Petugas: Bilal Bpk. Dian Latief, Muadzin Sdr. Rizal', 'Selesai'),
(2, 1, 'Sholat Jumat (J26-002)', '2026-01-09', '12:00:00', 'Masjid Baiturrahman', 'Ibadah Jumat Rutin', 'Petugas: Bilal Bpk. Marjaya, Muadzin Sdr. Fauzan', 'Selesai'),
(3, 1, 'Sholat Jumat (J26-003)', '2026-01-16', '12:00:00', 'Masjid Baiturrahman', 'Ibadah Jumat Rutin', 'Petugas: Bilal Ustadz Bahram, Muadzin Bpk. Abdullah', 'Selesai'),
(4, 1, 'Sholat Jumat (J26-004)', '2026-01-23', '12:00:00', 'Masjid Baiturrahman', 'Ibadah Jumat Rutin', 'Petugas: Bilal Bpk. Herman, Muadzin Sdr. Irfan', 'Selesai'),
(5, 1, 'Sholat Jumat (J26-005)', '2026-01-30', '12:00:00', 'Masjid Baiturrahman', 'Ibadah Jumat Rutin', 'Petugas: Bilal Sdr. Ridwan Faisal, Muadzin Sdr. Soni', 'Selesai'),
(6, 1, 'Sholat Jumat (J26-006)', '2026-02-06', '12:00:00', 'Masjid Baiturrahman', 'Ibadah Jumat Rutin', 'Petugas: Bilal Bpk. Ansori, Muadzin Sdr. Hafidz Alif', 'Selesai'),
(7, 1, 'Sholat Tarawih Malam 1 (TR-001)', '2026-02-18', '19:30:00', 'Masjid Baiturrahman', 'Ramadhan 1447 H', 'Petugas: Bilal Bpk. Herman, Doa Ust. Anjang', 'Terjadwal'),
(8, 1, 'Sholat Tarawih Malam 2 (TR-002)', '2026-02-19', '19:30:00', 'Masjid Baiturrahman', 'Ramadhan 1447 H', 'Petugas: Bilal Ust. Munawar, Doa Ust. Munawar', 'Terjadwal'),
(9, 1, 'Sholat Tarawih Malam 3 (TR-003)', '2026-02-20', '19:30:00', 'Masjid Baiturrahman', 'Ramadhan 1447 H', 'Petugas: Bilal Sdr. Ridwan F, Doa Ust. Anjang', 'Terjadwal'),
(10, 1, 'Pembangunan Lantai 2 Masjid', '2026-01-02', '08:00:00', 'Masjid Baiturrahman', 'Pengembangan Sarana Masjid', 'Pencatatan kas pembangunan lantai 2', 'Berjalan')
ON DUPLICATE KEY UPDATE nama_kegiatan = VALUES(nama_kegiatan), status_kegiatan = VALUES(status_kegiatan);

-- 4. Data Penugasan Narasumber
INSERT INTO penugasan_narasumbers (id_penugasan, id_narasumber, id_kegiatan, tanggal_penugasan, status_penugasan) VALUES
(1, 1, 1, '2026-01-02', 'Selesai'),
(2, 2, 2, '2026-01-09', 'Selesai'),
(3, 3, 3, '2026-01-16', 'Selesai'),
(4, 4, 4, '2026-01-23', 'Selesai'),
(5, 5, 5, '2026-01-30', 'Selesai'),
(6, 6, 6, '2026-02-06', 'Selesai'),
(7, 7, 7, '2026-02-18', 'Ditetapkan'),
(8, 8, 8, '2026-02-19', 'Ditetapkan'),
(9, 9, 9, '2026-02-20', 'Ditetapkan')
ON DUPLICATE KEY UPDATE status_penugasan = VALUES(status_penugasan);

-- 5. Data Donasi (Kas Pembangunan Lantai 2 & Setoran Musyahadah)
INSERT INTO donasis (id_donasi, id_bendahara, id_kegiatan, tanggal, nominal, jenis_donasi, nama_donatur, keterangan, bukti_donasi) VALUES
(1, 1, 10, '2026-01-02', 74304820.00, 'Pembangunan Lantai 2', 'Saldo Awal', 'T-PGB-001: Saldo awal pembangunan', NULL),
(2, 1, 10, '2026-01-08', 145000.00, 'Pembangunan Lantai 2 (QR)', 'Hamba Allah (QR)', 'T-PGB-0013: Infaq via QR', NULL),
(3, 1, NULL, '2024-02-01', 1200000.00, 'Setoran Musyahadah', 'Ibu Minar (RT 03/09 Cpy)', 'S-MSY-001: Periode iuran Nov 2023-Jan 2024', NULL),
(4, 1, NULL, '2024-02-19', 830000.00, 'Setoran Musyahadah', 'Bpk. Rendi (RT 05/13 Cpt)', 'S-MSY-002: Periode iuran Februari 2024', NULL),
(5, 1, NULL, '2024-02-19', 400000.00, 'Setoran Musyahadah', 'Hasan Sahri (RT 01/13 Cpt)', 'S-MSY-003: Periode iuran Februari 2024', NULL),
(6, 1, NULL, '2024-03-04', 950000.00, 'Setoran Musyahadah', 'Setoran RT 02/13 (Bpk. M. Syaban)', 'S-MSY-004: Periode iuran Maret 2024', NULL),
(7, 1, NULL, '2024-03-15', 600000.00, 'Setoran Musyahadah', 'Setoran RT 04/09 (Ibu Eni)', 'S-MSY-005: Periode iuran Februari - Maret 2024', NULL)
ON DUPLICATE KEY UPDATE nominal = VALUES(nominal), keterangan = VALUES(keterangan);

-- 6. Data Pengeluaran (Kas Pembangunan Lantai 2 & Uang Lelah / Bingkisan Kegiatan)
INSERT INTO pengeluarans (id_pengeluaran, id_kegiatan, id_bendahara, tanggal, nominal, jenis_pengeluaran, keterangan, bukti_pengeluaran) VALUES
(1, 10, 1, '2026-01-03', 30000.00, 'Administrasi Bank', 'T-PGB-0012: Adm BSI & BSI Net', NULL),
(2, NULL, 1, '2023-01-01', 300000.00, 'Uang Lelah & Bingkisan', 'P23-001: Ust. Obih Sobihat (standar 350000, penyesuaian internal, sudah diterima)', NULL),
(3, NULL, 1, '2023-01-01', 350000.00, 'Uang Lelah & Bingkisan', 'P23-002: Ust. Munawar (sesuai standar, sudah diterima)', NULL),
(4, NULL, 1, '2023-01-01', 300000.00, 'Uang Lelah & Bingkisan', 'P23-003: Ust. Anjang (standar 350000, penyesuaian internal, sudah diterima)', NULL),
(5, NULL, 1, '2023-01-01', 150000.00, 'Uang Lelah & Bingkisan', 'P23-007: Bpk. Amim (sesuai standar, sudah diterima)', NULL),
(6, NULL, 1, '2023-01-01', 0.00, 'Uang Lelah & Bingkisan', 'P23-009: Sdr. Soni (standar 150000, pembatalan, belum diterima)', NULL),
(7, NULL, 1, '2023-01-01', 200000.00, 'Uang Lelah & Bingkisan', 'P23-028: RW Jakwan (sesuai standar, sudah diterima)', NULL)
ON DUPLICATE KEY UPDATE nominal = VALUES(nominal), keterangan = VALUES(keterangan)[cite: 78, 79, 80];