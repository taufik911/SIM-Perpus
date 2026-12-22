# Panduan Proyek All-in-One — SIM-Perpus (Kelompok 4 TIF RP 25A)

## Identitas & Konteks
- **Proyek**: Sistem Informasi Manajemen Perpustakaan (SIM-Perpus)
- **Institusi**: Departemen Teknik Informatika, Universitas Teknologi Bandung (2026)
- **Mata Kuliah**: Rekayasa Perangkat Lunak (3 SKS) — Dosen: Dwi Rizki Bramantio, S.T., M.T.
- **Kelompok 4 TIF RP 25A**: Muhammad Dzikri Awaludin (25552011251), Rena Lidia (25552011187), Salman Ananda Yustie (25552011100), Taufik Hidayat (25552011096), Wafi Muhammad Zain (25552011290)
- **Model Proses**: **Agile** didukung pembuatan **prototype** antarmuka di tahap awal.
- **Tech Stack**: **React (Vite)** di `app/` + **Supabase (PostgreSQL, Auth, RLS)** di `supabase/` + **PlantUML / DFD** di `diagrams/`.

## Struktur Folder Utama
- `laporan/`: seluruh file laporan RPL (`docs/`, `data/`, `assets/`, `templates/`, `scripts/`, `output/`).
- `diagrams/`: sumber diagram bersama (`uml/` untuk OMG UML 2.5.1 PlantUML, `dfd/` untuk Context & DFD non-UML).
- `app/`: aplikasi web React (Vite) dengan struktur `pages/` terpisah per peran (`public/`, `anggota/`, `petugas/`, `pengelola/`).
- `supabase/`: skema PostgreSQL (`migrations/`), kebijakan RLS, `seed.sql`, dan `functions/`.
- `changelog.md`: catatan setiap perubahan lintas laporan, diagram, database, dan aplikasi.

## Aturan Bisnis Baku (Single Source of Truth)
- **Aktor baku (3 peran RBAC)**:
  1. `Anggota Perpustakaan (Mahasiswa)`
  2. `Petugas Perpustakaan`
  3. `Pengelola Perpustakaan`
- **Jenis koleksi**: buku fisik, jurnal cetak, dan referensi skripsi (memiliki *call number*, lokasi rak, dan nomor eksemplar unik).
- **Di luar ruang lingkup**: tidak ada *payment gateway* untuk pembayaran denda dan tidak ada layanan pengiriman buku ke alamat mahasiswa.
- **Batas pinjam maksimal**: **3 eksemplar** per anggota.
- **Masa pinjam standar**: **7 hari kalender**.
- **Batas pengambilan reservasi daring (*hold*)**: **1 × 24 jam** (batal otomatis jika lewat).
- **Denda keterlambatan**: **Rp1.000 per hari per eksemplar**.

## Aturan Kerja Agent
- Untuk revisi yang menyentuh banyak file/domain, tampilkan dulu daftar file & rencana perubahannya sebelum mengedit.
- Gunakan ID berurutan dan konsisten: `FR-xx`, `NF-xx`, `US-xx`, `UC-xx`, `TC-xx`.
- Setiap perubahan pada aturan bisnis, fitur, skema DB, atau diagram wajib dicek dampaknya ke bagian lain (`laporan/`, `diagrams/`, `app/`, `supabase/`).
- Catat setiap perubahan selesai di `changelog.md` (tanggal, domain/file, ringkasan).
- Untuk aturan detail per bidang, baca rule modular yang relevan di `.agents/rules/`.
