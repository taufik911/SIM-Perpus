---
trigger: model_decision
description: "Aktifkan saat mengedit, menambah, mengekspor, atau mengaudit bab laporan RPL, SRS, User Story, Acceptance Criteria, Prioritas, RTM, atau Daftar Pustaka di folder laporan/."
---

# Aturan Laporan RPL (Sesuai Ketentuan UTS UTB)

1. **Format Dokumen**
   - Kertas **A4**, Font **Times New Roman 12 pt**, spasi **1,5**, margin **kiri 4 cm; atas, kanan, bawah 3 cm**.
   - Urutan wajib: Sampul → Daftar Isi (Daftar Tabel & Gambar) → BAB I (1.1–1.7) → BAB II (2.1–2.10) → BAB III (3.1–3.7) → BAB IV (4.1–4.6) → Daftar Pustaka.
   - Ekspor Word/PDF menggunakan `laporan/scripts/export.ps1` (dengan `laporan/templates/template.docx` jika tersedia).

2. **Bahasa & Penomoran**
   - Gunakan bahasa Indonesia akademik yang natural, jelas, dan tidak kaku.
   - Setiap tabel dan gambar wajib diberi nomor, judul, dan penjelasan di dalam teks.
   - Gunakan kode `FR-xx` (bukan kode lama `F-xx`) dan aktor baku sesuai `AGENTS.md`.

3. **Audit Konsistensi Lintas Bab**
   - Setiap perubahan `FR-xx` di `laporan/docs/02-bab2-srs.md` wajib diperiksa dampaknya ke Tabel 2.6–2.10, Bab III (`UC-xx`, Activity, DFD, Kamus Data), Bab IV (Tabel 4.1–4.3 & *balancing*), dan file terkait di `diagrams/`, `supabase/`, atau `app/`.
   - Setiap lampiran baru di `laporan/docs/lampiran/` wajib didaftarkan di `laporan/docs/00-sampul-dan-daftar.md`.
