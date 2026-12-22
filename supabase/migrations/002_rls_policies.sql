-- Aktifkan Row Level Security (RLS) di seluruh tabel (NF-01)
ALTER TABLE anggota ENABLE ROW LEVEL SECURITY;
ALTER TABLE staf ENABLE ROW LEVEL SECURITY;
ALTER TABLE koleksi_buku ENABLE ROW LEVEL SECURITY;
ALTER TABLE transaksi_peminjaman ENABLE ROW LEVEL SECURITY;
ALTER TABLE bookmark ENABLE ROW LEVEL SECURITY;
ALTER TABLE denda ENABLE ROW LEVEL SECURITY;
ALTER TABLE pesan_chat ENABLE ROW LEVEL SECURITY;

-- Katalog buku dapat dibaca secara publik (UC-02 tanpa login)
CREATE POLICY "katalog_publik_baca"
ON koleksi_buku FOR SELECT
USING (true);

-- Anggota hanya dapat membaca profil miliknya sendiri
CREATE POLICY "anggota_baca_profil_sendiri"
ON anggota FOR SELECT
USING (auth.uid() = auth_user_id);

-- Anggota dapat mengelola bookmark miliknya sendiri (UC-03)
CREATE POLICY "anggota_kelola_bookmark_sendiri"
ON bookmark FOR ALL
USING (
    EXISTS (
        SELECT 1 FROM anggota a
        WHERE a.nim = bookmark.nim AND a.auth_user_id = auth.uid()
    )
);

-- Anggota dapat membaca riwayat & status peminjaman miliknya sendiri (UC-05)
CREATE POLICY "anggota_baca_transaksi_sendiri"
ON transaksi_peminjaman FOR SELECT
USING (
    EXISTS (
        SELECT 1 FROM anggota a
        WHERE a.nim = transaksi_peminjaman.nim AND a.auth_user_id = auth.uid()
    )
);

-- TODO: Lengkapi policy khusus peran 'petugas' dan 'pengelola' sesuai kebutuhan auth di app/
