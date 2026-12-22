---
trigger: model_decision
description: "Aktifkan saat membuat, mengubah, atau mengaudit skema PostgreSQL, migrasi SQL, kebijakan RLS, atau koneksi Supabase di folder supabase/."
---

# Aturan Database Supabase (PostgreSQL)

1. **Standar Skema**
   - Gunakan tipe data PostgreSQL yang tepat (`TIMESTAMPTZ` untuk waktu/tanggal+jam seperti `waktu_kirim` dan `tanggal_reservasi`, `VARCHAR`, `ENUM`, `INTEGER`).
   - Simpan setiap perubahan skema sebagai file SQL terurut di `supabase/migrations/`.
   - Pertahankan aturan bisnis baku: maks **3 eksemplar**, masa pinjam **7 hari kalender**, *hold* reservasi **1 × 24 jam**, denda **Rp1.000 per hari per eksemplar**.

2. **Keamanan & RBAC (NF-01)**
   - Aktifkan **Row Level Security (RLS)** di semua tabel.
   - Pisahkan hak akses sesuai 3 peran: `anggota`, `petugas`, dan `pengelola`.
   - Jangan pernah menaruh `service_role` key di folder `app/`.

3. **Sinkronisasi ke Laporan & Diagram**
   - Setiap perubahan tabel/kolom wajib dicek kesesuaiannya dengan **Kamus Data** di `laporan/docs/03-bab3-analisis-sistem.md` dan `diagrams/uml/erd-sim-perpus.puml`.
