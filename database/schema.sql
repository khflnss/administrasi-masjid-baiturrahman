-- Database Schema: Sistem Informasi Administrasi Kegiatan dan Donasi Masjid Baiturrahman
-- Target DBMS: MySQL 8.x

CREATE DATABASE IF NOT EXISTS administrasi_masjid_baiturrahman
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE administrasi_masjid_baiturrahman;

-- 1. Tabel DKM (Pengelola Kegiatan, Narasumber, Kepanitiaan & Laporan Kegiatan)
CREATE TABLE IF NOT EXISTS dkms (
    id_dkm INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(120) NOT NULL,
    username VARCHAR(60) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 2. Tabel Bendahara (Pengelola Donasi, Pengeluaran & Laporan Keuangan)
CREATE TABLE IF NOT EXISTS bendaharas (
    id_bendahara INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(120) NOT NULL,
    username VARCHAR(60) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 3. Tabel Narasumber (Penceramah / Khatib / Pemateri)
CREATE TABLE IF NOT EXISTS narasumbers (
    id_narasumber INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(120) NOT NULL,
    alamat TEXT NULL,
    no_hp VARCHAR(25) NULL,
    keahlian VARCHAR(150) NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 4. Tabel Kegiatan
CREATE TABLE IF NOT EXISTS kegiatans (
    id_kegiatan INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_dkm INT UNSIGNED NULL,
    nama_kegiatan VARCHAR(150) NOT NULL,
    tanggal DATE NOT NULL,
    waktu TIME NULL,
    lokasi VARCHAR(150) NOT NULL,
    tema VARCHAR(150) NULL,
    deskripsi TEXT NULL,
    status_kegiatan VARCHAR(40) NOT NULL DEFAULT 'Terjadwal',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_kegiatans_dkm
        FOREIGN KEY (id_dkm) REFERENCES dkms(id_dkm)
        ON DELETE SET NULL
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- 5. Tabel Kepanitiaan
CREATE TABLE IF NOT EXISTS kepanitiaans (
    id_kepanitiaan INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_kegiatan INT UNSIGNED NOT NULL,
    nama_panitia VARCHAR(120) NOT NULL,
    jabatan VARCHAR(100) NULL,
    tugas TEXT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_kepanitiaans_kegiatan
        FOREIGN KEY (id_kegiatan) REFERENCES kegiatans(id_kegiatan)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- 6. Tabel Penugasan Narasumber (Relasi Many-to-Many Kegiatan & Narasumber)
CREATE TABLE IF NOT EXISTS penugasan_narasumbers (
    id_penugasan INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_narasumber INT UNSIGNED NOT NULL,
    id_kegiatan INT UNSIGNED NOT NULL,
    tanggal_penugasan DATE NOT NULL,
    status_penugasan VARCHAR(40) NOT NULL DEFAULT 'Ditetapkan',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY uq_penugasan_kegiatan_narasumber (id_kegiatan, id_narasumber),
    CONSTRAINT fk_penugasan_narasumber
        FOREIGN KEY (id_narasumber) REFERENCES narasumbers(id_narasumber)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_penugasan_kegiatan
        FOREIGN KEY (id_kegiatan) REFERENCES kegiatans(id_kegiatan)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- 7. Tabel Donasi (Pemasukan)
CREATE TABLE IF NOT EXISTS donasis (
    id_donasi INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_bendahara INT UNSIGNED NULL,
    id_kegiatan INT UNSIGNED NULL,
    tanggal DATE NOT NULL,
    nominal DECIMAL(15, 2) NOT NULL,
    jenis_donasi VARCHAR(80) NOT NULL,
    nama_donatur VARCHAR(120) NULL,
    keterangan TEXT NULL,
    bukti_donasi VARCHAR(255) NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_donasis_bendahara
        FOREIGN KEY (id_bendahara) REFERENCES bendaharas(id_bendahara)
        ON DELETE SET NULL
        ON UPDATE CASCADE,
    CONSTRAINT fk_donasis_kegiatan
        FOREIGN KEY (id_kegiatan) REFERENCES kegiatans(id_kegiatan)
        ON DELETE SET NULL
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- 8. Tabel Pengeluaran
CREATE TABLE IF NOT EXISTS pengeluarans (
    id_pengeluaran INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_kegiatan INT UNSIGNED NULL,
    id_bendahara INT UNSIGNED NULL,
    tanggal DATE NOT NULL,
    nominal DECIMAL(15, 2) NOT NULL,
    jenis_pengeluaran VARCHAR(80) NOT NULL,
    keterangan TEXT NULL,
    bukti_pengeluaran VARCHAR(255) NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_pengeluarans_kegiatan
        FOREIGN KEY (id_kegiatan) REFERENCES kegiatans(id_kegiatan)
        ON DELETE SET NULL
        ON UPDATE CASCADE,
    CONSTRAINT fk_pengeluarans_bendahara
        FOREIGN KEY (id_bendahara) REFERENCES bendaharas(id_bendahara)
        ON DELETE SET NULL
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Index bantu untuk filter tanggal & pencarian status
CREATE INDEX idx_kegiatans_tanggal_status ON kegiatans(tanggal, status_kegiatan);
CREATE INDEX idx_donasis_tanggal ON donasis(tanggal);
CREATE INDEX idx_pengeluarans_tanggal ON pengeluarans(tanggal);