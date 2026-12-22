-- Skema awal PostgreSQL (Supabase) untuk SIM-Perpus
-- Sudah diselaraskan dengan aturan bisnis baku:
-- - Maks pinjam: 3 eksemplar
-- - Masa pinjam standar: 7 hari kalender
-- - Batas pengambilan reservasi (hold): 1 x 24 jam
-- - Denda keterlambatan: Rp1.000 per hari per eksemplar

-- ENUM types
CREATE TYPE user_role AS ENUM ('anggota', 'petugas', 'pengelola');
CREATE TYPE status_akun AS ENUM ('Aktif', 'Non-Aktif');
CREATE TYPE jenis_koleksi_enum AS ENUM ('Buku Fisik', 'Jurnal Cetak', 'Referensi Skripsi');
CREATE TYPE status_transaksi_enum AS ENUM ('Reservasi', 'Dipinjam', 'Selesai', 'Dibatalkan');
CREATE TYPE status_denda_enum AS ENUM ('Belum Lunas', 'Lunas');
CREATE TYPE pengirim_chat_enum AS ENUM ('Mahasiswa', 'Petugas');
CREATE TYPE status_baca_enum AS ENUM ('Terkirim', 'Dibaca');

-- 1. Profil Pengguna / Staf & Anggota (terhubung ke auth.users Supabase)
CREATE TABLE anggota (
    nim VARCHAR(15) PRIMARY KEY,
    auth_user_id UUID UNIQUE REFERENCES auth.users(id) ON DELETE SET NULL,
    nama_lengkap VARCHAR(100) NOT NULL,
    prodi VARCHAR(50) NOT NULL,
    no_hp VARCHAR(15) NOT NULL,
    status_anggota status_akun NOT NULL DEFAULT 'Aktif',
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE staf (
    username_petugas VARCHAR(50) PRIMARY KEY,
    auth_user_id UUID UNIQUE REFERENCES auth.users(id) ON DELETE SET NULL,
    nama_lengkap VARCHAR(100) NOT NULL,
    role user_role NOT NULL CHECK (role IN ('petugas', 'pengelola')),
    status_aktif status_akun NOT NULL DEFAULT 'Aktif',
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 2. Koleksi Buku (D2)
CREATE TABLE koleksi_buku (
    id_buku SERIAL PRIMARY KEY,
    no_eksemplar VARCHAR(25) UNIQUE NOT NULL,
    nomor_panggil VARCHAR(30) NOT NULL,
    judul VARCHAR(150) NOT NULL,
    jenis_koleksi jenis_koleksi_enum NOT NULL,
    penulis VARCHAR(100) NOT NULL,
    penerbit VARCHAR(100) NOT NULL,
    tahun_terbit SMALLINT NOT NULL,
    lokasi_rak VARCHAR(30) NOT NULL,
    stok INTEGER NOT NULL CHECK (stok >= 0),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 3. Reservasi & Peminjaman (D3)
CREATE TABLE transaksi_peminjaman (
    id_transaksi SERIAL PRIMARY KEY,
    kode_reservasi VARCHAR(20) UNIQUE,
    nim VARCHAR(15) NOT NULL REFERENCES anggota(nim),
    id_buku INTEGER NOT NULL REFERENCES koleksi_buku(id_buku),
    username_petugas VARCHAR(50) REFERENCES staf(username_petugas),
    tanggal_reservasi TIMESTAMPTZ,
    batas_ambil_reservasi TIMESTAMPTZ, -- tanggal_reservasi + 24 jam
    tanggal_pinjam DATE,
    tanggal_jatuh_tempo DATE,          -- tanggal_pinjam + 7 hari kalender
    tanggal_kembali DATE,
    status_transaksi status_transaksi_enum NOT NULL DEFAULT 'Reservasi',
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 4. Bookmark (D4)
CREATE TABLE bookmark (
    id_bookmark SERIAL PRIMARY KEY,
    nim VARCHAR(15) NOT NULL REFERENCES anggota(nim) ON DELETE CASCADE,
    id_buku INTEGER NOT NULL REFERENCES koleksi_buku(id_buku) ON DELETE CASCADE,
    tanggal_simpan TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (nim, id_buku)
);

-- 5. Denda (D5) - tarif baku Rp1.000 per hari per eksemplar
CREATE TABLE denda (
    id_denda SERIAL PRIMARY KEY,
    id_transaksi INTEGER NOT NULL UNIQUE REFERENCES transaksi_peminjaman(id_transaksi),
    jumlah_hari_telat INTEGER NOT NULL CHECK (jumlah_hari_telat >= 0),
    tarif_per_hari INTEGER NOT NULL DEFAULT 1000,
    nominal_denda INTEGER GENERATED ALWAYS AS (jumlah_hari_telat * tarif_per_hari) STORED,
    status_denda status_denda_enum NOT NULL DEFAULT 'Belum Lunas',
    tanggal_bayar DATE
);

-- 6. Pesan Chat Bantuan (D6)
CREATE TABLE pesan_chat (
    id_pesan SERIAL PRIMARY KEY,
    nim VARCHAR(15) NOT NULL REFERENCES anggota(nim) ON DELETE CASCADE,
    username_petugas VARCHAR(50) REFERENCES staf(username_petugas),
    pengirim pengirim_chat_enum NOT NULL,
    isi_pesan TEXT NOT NULL CHECK (char_length(trim(isi_pesan)) > 0),
    waktu_kirim TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    status_baca status_baca_enum NOT NULL DEFAULT 'Terkirim'
);
