---
trigger: model_decision
description: "Aktifkan saat menulis, merefactor, atau meninjau kode aplikasi web React (Vite) dan integrasi Supabase di folder app/."
---

# Aturan Pengembangan Aplikasi React (SIM-Perpus)

1. **Struktur & Arsitektur**
   - Pisahkan halaman berdasarkan peran di `app/src/pages/`: `public/`, `anggota/`, `petugas/`, dan `pengelola/` agar selaras 1-ke-1 dengan `UC-01`–`UC-11`.
   - Semua panggilan Supabase diletakkan di `app/src/services/`, bukan langsung di dalam komponen UI.
   - Gunakan `app/src/lib/supabaseClient.js` dengan `import.meta.env.VITE_SUPABASE_URL` dan `import.meta.env.VITE_SUPABASE_ANON_KEY`.

2. **Keamanan & RBAC**
   - Proteksi route sesuai peran dari `AuthContext` (`anggota`, `petugas`, `pengelola`).
   - Pastikan validasi aturan bisnis (kuota 3 eksemplar, bebas denda, stok > 0, denda Rp1.000/hari/eksemplar) tetap diperiksa di database/server, bukan hanya di UI.

3. **UI/UX Responsif (NF-03 & NF-05)**
   - Pastikan tampilan responsif untuk *desktop* dan *mobile*.
   - Gunakan label form yang jelas, bahasa Indonesia yang natural, dan komponen modular di `app/src/components/`.
