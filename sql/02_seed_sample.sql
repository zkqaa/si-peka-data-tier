SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;
USE `db_sipeka`;

INSERT INTO `role` (`id`, `nama_role`, `akses_kas`) VALUES
  (1, 'admin', 1),
  (2, 'bendahara', 1),
  (3, 'operator', 0),
  (4, 'peserta', 0);

-- Password ter-hash bcrypt (password_hash PHP PASSWORD_BCRYPT)
-- Kredensial uji (plaintext): nana_admin/admin123, azka_kas/bendahara123, alex_ops/operator123,
-- kapten_polindra/tim01, kapten_garuda/tim02, kapten_cyber/tim03
INSERT INTO `user` (`id`, `id_role`, `username`, `password`, `nama`, `active`) VALUES
  (1, 1, 'nana_admin', '$2y$12$WlRJRIK5SMiaXLOksusQcORBW9bmZpGN4QjtrWOedX.HbbSFbym..', 'Nana Irawan', 1),
  (2, 2, 'azka_kas', '$2y$12$5pE7RBjgFf9rPgQ3XNX6ducvQ/GGm4Ef30K8ZhmotqIyODFpz57q.', 'Muhammad Azka Syamil J.', 1),
  (3, 3, 'alex_ops', '$2y$12$TU5AT7AUS3BY2bEtvN41YOzZUPNOHHbU2.7TJN2wgdhSoq9Pq0fnm', 'Alexander Raynanda W.', 1),
  (4, 4, 'kapten_polindra', '$2y$12$nmBhH2jpvJDobPDPpad30.96gYRABb0DtPqC30B116uuw8eyLO3uG', 'Rizky Pratama', 1),
  (5, 4, 'kapten_garuda', '$2y$12$rKtR0suIJC62QUaodOgeqO6Qte8AQ4xAYr5vddSrKxZ0D8Sf9PuW.', 'Dimas Saputra', 1),
  (6, 4, 'kapten_cyber', '$2y$12$wDaC5jTFf1yrWZrK1LtDbOlaN71ArgwQMWwn6tOt.ctr9XL5mXLhC', 'Fajar Nugroho', 1);

INSERT INTO `cabang_game` (`id`, `nama_game`, `singkatan`, `ukuran_tim_inti`, `biaya_registrasi`, `active`) VALUES
  (1, 'Mobile Legends: Bang Bang', 'MLBB', 5, 150000, 1),
  (2, 'Valorant', 'VAL', 5, 200000, 1),
  (3, 'PUBG Mobile', 'PUBGM', 4, 125000, 1),
  (4, 'eFootball', 'EFB', 1, 50000, 1);

INSERT INTO `tim` (`id`, `id_game`, `nama_tim`, `singkatan_tim`, `kapten`, `kontak`, `status_bayar`, `active`) VALUES
  (1, 1, 'Polindra Phoenix', 'PLX', 'Rizky Pratama', '081234567801', 'LUNAS', 1),
  (2, 1, 'Indramayu Garuda', 'IGD', 'Dimas Saputra', '081234567802', 'LUNAS', 1),
  (3, 1, 'Cyber Pantura', 'CYP', 'Fajar Nugroho', '081234567803', 'LUNAS', 1),
  (4, 1, 'Cimanuk Esports', 'CMK', 'Bagas Ramadhan', '081234567804', 'LUNAS', 1),
  (5, 1, 'Cantigi Knight', 'CTK', 'Ilham Maulana', '081234567805', 'LUNAS', 1),
  (6, 1, 'Bima Sakti Squad', 'BSS', 'Reza Kurniawan', '081234567806', 'LUNAS', 1),
  (7, 1, 'Wiralodra Vanguard', 'WRV', 'Andi Wijaya', '081234567807', 'BELUM_LUNAS', 0),
  (8, 2, 'Polindra Valorant', 'PLV', 'Kevin Hartono', '081234567808', 'LUNAS', 1);

INSERT INTO `pemain` (`id`, `id_tim`, `nickname`, `nama_lengkap`, `role_ingame`, `is_inti`) VALUES
  (1, 1, 'PLX.Rizky', 'Rizky Pratama', 'Jungler', 1),
  (2, 1, 'PLX.Ardi', 'Ardiansyah', 'Gold Laner', 1),
  (3, 1, 'PLX.Bayu', 'Bayu Setiawan', 'Mid Laner', 1),
  (4, 1, 'PLX.Taufik', 'Taufik Hidayat', 'EXP Laner', 1),
  (5, 1, 'PLX.Yoga', 'Yoga Permana', 'Roamer', 1),
  (6, 1, 'PLX.Rafi', 'Rafi Ahmad', 'Flex (Cadangan)', 0),
  (7, 2, 'IGD.Dimas', 'Dimas Saputra', 'Jungler', 1),
  (8, 2, 'IGD.Hendra', 'Hendra Gunawan', 'Gold Laner', 1),
  (9, 2, 'IGD.Naufal', 'Naufal Hakim', 'Mid Laner', 1),
  (10, 2, 'IGD.Galih', 'Galih Prakoso', 'EXP Laner', 1),
  (11, 2, 'IGD.Zaki', 'Zaki Mubarak', 'Roamer', 1),
  (12, 3, 'CYP.Fajar', 'Fajar Nugroho', 'Jungler', 1),
  (13, 3, 'CYP.Deni', 'Deni Kurnia', 'Gold Laner', 1),
  (14, 4, 'CMK.Bagas', 'Bagas Ramadhan', 'Jungler', 1),
  (15, 5, 'CTK.Ilham', 'Ilham Maulana', 'Jungler', 1),
  (16, 6, 'BSS.Reza', 'Reza Kurniawan', 'Jungler', 1);

INSERT INTO `pengaturan_turnamen` (`id`, `id_game`, `nama_turnamen`, `poin_menang`, `poin_seri`, `poin_kalah`, `bo_liga`, `bo_playoff`, `top_lolos_playoff`, `ws_host`, `ws_port`) VALUES
  (1, 1, 'Polindra Esports League S1 (MLBB)', 1, 0, 0, 3, 5, 4, '127.0.0.1', 3000),
  (2, 2, 'Polindra Valorant Cup 2026', 3, 1, 0, 1, 3, 4, '127.0.0.1', 3000);

INSERT INTO `fase_kompetisi` (`id`, `id_turnamen`, `nama_fase`, `tipe_fase`, `urutan`, `status`) VALUES
  (1, 1, 'Regular Season (Liga)', 'LIGA', 1, 'SELESAI'),
  (2, 1, 'Playoffs (Upper & Lower Bracket)', 'KNOCKOUT', 2, 'BERLANGSUNG'),
  (3, 2, 'Babak Gugur Utama', 'KNOCKOUT', 1, 'BELUM_MULAI');

INSERT INTO `pertandingan` (`id`, `id_fase`, `kode_match`, `babak`, `tanggal`, `waktu`, `id_tim_a`, `id_tim_b`, `skor_a`, `skor_b`, `best_of`, `status_match`, `id_pemenang`) VALUES
  (1, 1, 'REG-W1-M01', 'Week 1 - Day 1', '2026-11-14', '13:00:00', 1, 2, 2, 0, 3, 'SELESAI', 1),
  (2, 1, 'REG-W1-M02', 'Week 1 - Day 1', '2026-11-14', '15:30:00', 3, 4, 2, 1, 3, 'SELESAI', 3),
  (3, 1, 'REG-W1-M03', 'Week 1 - Day 2', '2026-11-15', '13:00:00', 5, 6, 1, 2, 3, 'SELESAI', 6),
  (4, 1, 'REG-W2-M04', 'Week 2 - Day 1', '2026-11-21', '13:00:00', 1, 3, 2, 1, 3, 'SELESAI', 1),
  (5, 1, 'REG-W2-M05', 'Week 2 - Day 1', '2026-11-21', '15:30:00', 2, 4, 2, 0, 3, 'SELESAI', 2),
  (6, 1, 'REG-W2-M06', 'Week 2 - Day 2', '2026-11-22', '13:00:00', 1, 6, 2, 0, 3, 'SELESAI', 1),
  (7, 2, 'PO-UB-SF1', 'Upper Bracket SF', '2026-12-05', '14:00:00', 1, 6, 3, 1, 5, 'SELESAI', 1),
  (8, 2, 'PO-UB-SF2', 'Upper Bracket SF', '2026-12-05', '17:00:00', 3, 2, 2, 3, 5, 'SELESAI', 2),
  (9, 2, 'PO-LB-R1', 'Lower Bracket R1', '2026-12-06', '14:00:00', 6, 3, 1, 2, 5, 'LIVE', NULL),
  (10, 2, 'PO-UB-FIN', 'Upper Bracket Final', '2026-12-06', '18:30:00', 1, 2, 0, 0, 5, 'TERJADWAL', NULL);

-- net_game_win dihitung otomatis oleh generated column (game_win - game_lose)
INSERT INTO `klasemen` (`id`, `id_fase`, `id_tim`, `main`, `menang`, `kalah`, `game_win`, `game_lose`, `poin`) VALUES
  (1, 1, 1, 3, 3, 0, 6, 1, 3),
  (2, 1, 2, 2, 1, 1, 2, 2, 1),
  (3, 1, 3, 2, 1, 1, 3, 3, 1),
  (4, 1, 6, 2, 1, 1, 2, 3, 1),
  (5, 1, 5, 1, 0, 1, 1, 2, 0),
  (6, 1, 4, 2, 0, 2, 1, 4, 0);

INSERT INTO `metode_pembayaran` (`id`, `keterangan`, `beban_persen`) VALUES
  (1, 'Tunai', 0),
  (2, 'QRIS', 0.7),
  (3, 'Transfer Bank', 0),
  (4, 'E-Wallet (Dana/OVO)', 0.7);

INSERT INTO `kategori_kas` (`id`, `nama_kategori`, `jenis`, `keterangan`) VALUES
  (1, 'Biaya Registrasi Tim', 'MASUK', 'Pemasukan pendaftaran peserta turnamen'),
  (2, 'Dana Sponsor', 'MASUK', 'Dukungan dana dari sponsor/mitra acara'),
  (3, 'Kas Awal Organisasi', 'MASUK', 'Alokasi kas awal dari UKM Esports'),
  (4, 'Prize Pool (Hadiah)', 'KELUAR', 'Distribusi hadiah Juara 1, 2, 3 & MVP'),
  (5, 'Sewa Venue & Internet', 'KELUAR', 'Biaya aula, listrik, dan koneksi Wi-Fi'),
  (6, 'Operasional & Konsumsi', 'KELUAR', 'Konsumsi panitia, ID card, dan banner');

INSERT INTO `validasi_pembayaran` (`id`, `no_pembayaran`, `id_tim`, `id_metode_pembayaran`, `tanggal_bayar`, `nominal`, `status_validasi`, `id_user_validator`) VALUES
  (1, 'PAY-20261105-001', 1, 2, '2026-11-05', 150000, 'TERVALIDASI', 2),
  (2, 'PAY-20261105-002', 2, 3, '2026-11-05', 150000, 'TERVALIDASI', 2),
  (3, 'PAY-20261106-003', 3, 1, '2026-11-06', 150000, 'TERVALIDASI', 2),
  (4, 'PAY-20261106-004', 4, 2, '2026-11-06', 150000, 'TERVALIDASI', 2),
  (5, 'PAY-20261107-005', 5, 4, '2026-11-07', 150000, 'TERVALIDASI', 2),
  (6, 'PAY-20261108-006', 6, 3, '2026-11-08', 150000, 'TERVALIDASI', 2),
  (7, 'PAY-20261109-007', 7, 2, '2026-11-09', 150000, 'PENDING', NULL),
  (8, 'PAY-20261110-008', 8, 3, '2026-11-10', 200000, 'TERVALIDASI', 2);

INSERT INTO `kas_transaksi` (`id`, `no_transaksi`, `tanggal`, `waktu`, `id_kategori_kas`, `id_metode_pembayaran`, `id_validasi`, `id_user`, `keterangan`, `kas_masuk`, `kas_keluar`, `biaya_admin`, `nominal_bersih`) VALUES
  (1, 'KAS-IN-20261101-001', '2026-11-01', '09:00:00', 3, 3, NULL, 2, 'Saldo Awal Kas Panitia UKM Esports', 1500000, 0, 0, 1500000),
  (2, 'KAS-IN-20261105-002', '2026-11-05', '10:15:20', 1, 2, 1, 2, 'Registrasi Tim Polindra Phoenix (MLBB)', 150000, 0, 1050, 148950),
  (3, 'KAS-IN-20261105-003', '2026-11-05', '11:30:10', 1, 3, 2, 2, 'Registrasi Tim Indramayu Garuda (MLBB)', 150000, 0, 0, 150000),
  (4, 'KAS-IN-20261106-004', '2026-11-06', '13:05:44', 1, 1, 3, 2, 'Registrasi Tim Cyber Pantura (MLBB)', 150000, 0, 0, 150000),
  (5, 'KAS-IN-20261106-005', '2026-11-06', '14:20:00', 1, 2, 4, 2, 'Registrasi Tim Cimanuk Esports (MLBB)', 150000, 0, 1050, 148950),
  (6, 'KAS-IN-20261107-006', '2026-11-07', '09:45:12', 1, 4, 5, 2, 'Registrasi Tim Cantigi Knight (MLBB)', 150000, 0, 1050, 148950),
  (7, 'KAS-IN-20261108-007', '2026-11-08', '16:10:05', 1, 3, 6, 2, 'Registrasi Tim Bima Sakti Squad (MLBB)', 150000, 0, 0, 150000),
  (8, 'KAS-IN-20261110-008', '2026-11-10', '10:00:00', 2, 3, NULL, 2, 'Dana Sponsor Utama (Kopi Indramayu)', 2000000, 0, 0, 2000000),
  (9, 'KAS-IN-20261110-009', '2026-11-10', '14:12:30', 1, 3, 8, 2, 'Registrasi Tim Polindra Valorant (VAL)', 200000, 0, 0, 200000),
  (10, 'KAS-OUT-20261112-010', '2026-11-12', '15:00:00', 5, 3, NULL, 2, 'DP Sewa Aula & Paket Internet Dedicated', 0, 850000, 0, -850000),
  (11, 'KAS-OUT-20261114-011', '2026-11-14', '08:30:00', 6, 1, NULL, 2, 'Cetak Banner, ID Card & Konsumsi Week 1', 0, 425000, 0, -425000),
  (12, 'KAS-OUT-20261206-012', '2026-12-06', '12:00:00', 4, 3, NULL, 2, 'Alokasi Dana Prize Pool MLBB S1', 0, 1500000, 0, -1500000);

SET FOREIGN_KEY_CHECKS = 1;