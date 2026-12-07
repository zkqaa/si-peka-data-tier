SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

CREATE DATABASE IF NOT EXISTS `db_sipeka`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE `db_sipeka`;

DROP TABLE IF EXISTS `kas_transaksi`;
DROP TABLE IF EXISTS `validasi_pembayaran`;
DROP TABLE IF EXISTS `klasemen`;
DROP TABLE IF EXISTS `pertandingan`;
DROP TABLE IF EXISTS `fase_kompetisi`;
DROP TABLE IF EXISTS `pengaturan_turnamen`;
DROP TABLE IF EXISTS `pemain`;
DROP TABLE IF EXISTS `tim`;
DROP TABLE IF EXISTS `user`;
DROP TABLE IF EXISTS `kategori_kas`;
DROP TABLE IF EXISTS `metode_pembayaran`;
DROP TABLE IF EXISTS `cabang_game`;
DROP TABLE IF EXISTS `role`;

CREATE TABLE `role` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `nama_role` VARCHAR(50) NOT NULL UNIQUE,
    `akses_kas` TINYINT(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `user` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `id_role` INT NOT NULL,
    `username` VARCHAR(50) NOT NULL UNIQUE,
    `password` VARCHAR(255) NOT NULL,
    `nama` VARCHAR(100) NOT NULL,
    `active` TINYINT(1) NOT NULL DEFAULT 1,
    INDEX `idx_user_role` (`id_role`),
    CONSTRAINT `fk_user_role` FOREIGN KEY (`id_role`) REFERENCES `role`(`id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `cabang_game` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `nama_game` VARCHAR(100) NOT NULL,
    `singkatan` VARCHAR(15) NOT NULL UNIQUE,
    `ukuran_tim_inti` INT NOT NULL,
    `biaya_registrasi` DECIMAL(15, 2) NOT NULL DEFAULT 0.00,
    `active` TINYINT(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `tim` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `id_game` INT NOT NULL,
    `nama_tim` VARCHAR(100) NOT NULL,
    `singkatan_tim` VARCHAR(15) NOT NULL,
    `kapten` VARCHAR(100) NOT NULL,
    `kontak` VARCHAR(25) NOT NULL,
    `status_bayar` ENUM('BELUM_LUNAS', 'LUNAS') NOT NULL DEFAULT 'BELUM_LUNAS',
    `active` TINYINT(1) NOT NULL DEFAULT 1,
    INDEX `idx_tim_game` (`id_game`),
    CONSTRAINT `fk_tim_game` FOREIGN KEY (`id_game`) REFERENCES `cabang_game`(`id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `pemain` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `id_tim` INT NOT NULL,
    `nickname` VARCHAR(60) NOT NULL,
    `nama_lengkap` VARCHAR(100) NOT NULL,
    `role_ingame` VARCHAR(50) NOT NULL,
    `is_inti` TINYINT(1) NOT NULL DEFAULT 1,
    INDEX `idx_pemain_tim` (`id_tim`),
    CONSTRAINT `fk_pemain_tim` FOREIGN KEY (`id_tim`) REFERENCES `tim`(`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `pengaturan_turnamen` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `id_game` INT NOT NULL,
    `nama_turnamen` VARCHAR(120) NOT NULL,
    `poin_menang` INT NOT NULL DEFAULT 1,
    `poin_seri` INT NOT NULL DEFAULT 0,
    `poin_kalah` INT NOT NULL DEFAULT 0,
    `bo_liga` INT NOT NULL DEFAULT 3,
    `bo_playoff` INT NOT NULL DEFAULT 5,
    `top_lolos_playoff` INT NOT NULL DEFAULT 4,
    `ws_host` VARCHAR(100) NOT NULL DEFAULT '127.0.0.1',
    `ws_port` INT NOT NULL DEFAULT 3000,
    INDEX `idx_pengaturan_game` (`id_game`),
    CONSTRAINT `fk_pengaturan_game` FOREIGN KEY (`id_game`) REFERENCES `cabang_game`(`id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `fase_kompetisi` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `id_turnamen` INT NOT NULL,
    `nama_fase` VARCHAR(100) NOT NULL,
    `tipe_fase` ENUM('LIGA', 'KNOCKOUT') NOT NULL,
    `urutan` INT NOT NULL DEFAULT 1,
    `status` ENUM('BELUM_MULAI', 'BERLANGSUNG', 'SELESAI') NOT NULL DEFAULT 'BELUM_MULAI',
    INDEX `idx_fase_turnamen` (`id_turnamen`),
    CONSTRAINT `fk_fase_turnamen` FOREIGN KEY (`id_turnamen`) REFERENCES `pengaturan_turnamen`(`id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `pertandingan` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `id_fase` INT NOT NULL,
    `kode_match` VARCHAR(30) NOT NULL UNIQUE,
    `babak` VARCHAR(60) NOT NULL,
    `tanggal` DATE NOT NULL,
    `waktu` TIME NOT NULL,
    `id_tim_a` INT NOT NULL,
    `id_tim_b` INT NOT NULL,
    `skor_a` INT NOT NULL DEFAULT 0,
    `skor_b` INT NOT NULL DEFAULT 0,
    `best_of` INT NOT NULL DEFAULT 3,
    `status_match` ENUM('TERJADWAL', 'LIVE', 'SELESAI') NOT NULL DEFAULT 'TERJADWAL',
    `id_pemenang` INT NULL,
    INDEX `idx_pertandingan_fase` (`id_fase`),
    INDEX `idx_pertandingan_tima` (`id_tim_a`),
    INDEX `idx_pertandingan_timb` (`id_tim_b`),
    INDEX `idx_pertandingan_pemenang` (`id_pemenang`),
    CONSTRAINT `fk_pertandingan_fase` FOREIGN KEY (`id_fase`) REFERENCES `fase_kompetisi`(`id`) ON UPDATE CASCADE,
    CONSTRAINT `fk_pertandingan_tima` FOREIGN KEY (`id_tim_a`) REFERENCES `tim`(`id`) ON UPDATE CASCADE,
    CONSTRAINT `fk_pertandingan_timb` FOREIGN KEY (`id_tim_b`) REFERENCES `tim`(`id`) ON UPDATE CASCADE,
    CONSTRAINT `fk_pertandingan_pemenang` FOREIGN KEY (`id_pemenang`) REFERENCES `tim`(`id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `klasemen` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `id_fase` INT NOT NULL,
    `id_tim` INT NOT NULL,
    `main` INT NOT NULL DEFAULT 0,
    `menang` INT NOT NULL DEFAULT 0,
    `kalah` INT NOT NULL DEFAULT 0,
    `game_win` INT NOT NULL DEFAULT 0,
    `game_lose` INT NOT NULL DEFAULT 0,
    `net_game_win` INT GENERATED ALWAYS AS (`game_win` - `game_lose`) STORED,
    `poin` INT NOT NULL DEFAULT 0,
    INDEX `idx_klasemen_fase` (`id_fase`),
    INDEX `idx_klasemen_tim` (`id_tim`),
    CONSTRAINT `fk_klasemen_fase` FOREIGN KEY (`id_fase`) REFERENCES `fase_kompetisi`(`id`) ON UPDATE CASCADE,
    CONSTRAINT `fk_klasemen_tim` FOREIGN KEY (`id_tim`) REFERENCES `tim`(`id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `metode_pembayaran` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `keterangan` VARCHAR(60) NOT NULL,
    `beban_persen` DECIMAL(5, 2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `kategori_kas` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `nama_kategori` VARCHAR(80) NOT NULL,
    `jenis` ENUM('MASUK', 'KELUAR') NOT NULL,
    `keterangan` VARCHAR(255) NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `validasi_pembayaran` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `no_pembayaran` VARCHAR(35) NOT NULL UNIQUE,
    `id_tim` INT NOT NULL,
    `id_metode_pembayaran` INT NOT NULL,
    `tanggal_bayar` DATE NOT NULL,
    `nominal` DECIMAL(15, 2) NOT NULL,
    `status_validasi` ENUM('PENDING', 'TERVALIDASI', 'DITOLAK') NOT NULL DEFAULT 'PENDING',
    `id_user_validator` INT NULL,
    INDEX `idx_validasi_tim` (`id_tim`),
    INDEX `idx_validasi_metode` (`id_metode_pembayaran`),
    INDEX `idx_validasi_user` (`id_user_validator`),
    CONSTRAINT `fk_validasi_tim` FOREIGN KEY (`id_tim`) REFERENCES `tim`(`id`) ON UPDATE CASCADE,
    CONSTRAINT `fk_validasi_metode` FOREIGN KEY (`id_metode_pembayaran`) REFERENCES `metode_pembayaran`(`id`) ON UPDATE CASCADE,
    CONSTRAINT `fk_validasi_user` FOREIGN KEY (`id_user_validator`) REFERENCES `user`(`id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `kas_transaksi` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `no_transaksi` VARCHAR(35) NOT NULL UNIQUE,
    `tanggal` DATE NOT NULL,
    `waktu` TIME NOT NULL,
    `id_kategori_kas` INT NOT NULL,
    `id_metode_pembayaran` INT NOT NULL,
    `id_validasi` INT NULL,
    `id_user` INT NOT NULL,
    `keterangan` VARCHAR(255) NOT NULL,
    `kas_masuk` DECIMAL(15, 2) NOT NULL DEFAULT 0.00,
    `kas_keluar` DECIMAL(15, 2) NOT NULL DEFAULT 0.00,
    `biaya_admin` DECIMAL(15, 2) NOT NULL DEFAULT 0.00,
    `nominal_bersih` DECIMAL(15, 2) NOT NULL DEFAULT 0.00,
    INDEX `idx_kas_kategori` (`id_kategori_kas`),
    INDEX `idx_kas_metode` (`id_metode_pembayaran`),
    INDEX `idx_kas_validasi` (`id_validasi`),
    INDEX `idx_kas_user` (`id_user`),
    CONSTRAINT `fk_kas_kategori` FOREIGN KEY (`id_kategori_kas`) REFERENCES `kategori_kas`(`id`) ON UPDATE CASCADE,
    CONSTRAINT `fk_kas_metode` FOREIGN KEY (`id_metode_pembayaran`) REFERENCES `metode_pembayaran`(`id`) ON UPDATE CASCADE,
    CONSTRAINT `fk_kas_validasi` FOREIGN KEY (`id_validasi`) REFERENCES `validasi_pembayaran`(`id`) ON UPDATE CASCADE,
    CONSTRAINT `fk_kas_user` FOREIGN KEY (`id_user`) REFERENCES `user`(`id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

SET FOREIGN_KEY_CHECKS = 1;