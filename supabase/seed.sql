-- Data dummy awal untuk pengujian lokal SIM-Perpus
-- Tambahkan data koleksi contoh di sini bila diperlukan.

INSERT INTO koleksi_buku (no_eksemplar, nomor_panggil, judul, jenis_koleksi, penulis, penerbit, tahun_terbit, lokasi_rak, stok)
VALUES
  ('EKS-001', '005.1 PRE r', 'Rekayasa Perangkat Lunak', 'Buku Fisik', 'Roger S. Pressman', 'Andi Publisher', 2012, 'Rak A-01', 3),
  ('EKS-002', '005.1 SOM s', 'Software Engineering', 'Buku Fisik', 'Ian Sommerville', 'Pearson', 2016, 'Rak A-02', 2);
