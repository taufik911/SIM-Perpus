# Changelog — SIM-Perpus

Semua perubahan lintas **laporan**, **diagram**, **aplikasi React**, dan **database Supabase** dicatat di sini.

## [2026-12-22] — Aktivasi Tampilan Gambar Markdown di Bab III
- **Bab III (`laporan/docs/03-bab3-analisis-sistem.md`)**: Menghapus *backtick* di sekeliling sintaks gambar `![...](../assets/*.png)` pada Gambar 3.1–3.6 agar gambar diagram tampil di pratinjau GitHub dan ikut ter-render saat ekspor Pandoc.

## [2026-12-22] — Otomatisasi Render PlantUML via GitHub Actions
- **CI/CD (`.github/workflows/render-plantuml.yml`)**: Menambahkan workflow GitHub Actions untuk merender otomatis seluruh file `.puml` di `diagrams/uml/` menjadi `.png` di `laporan/assets/` (dengan Java 17, Graphviz, dan rilis PlantUML terbaru) setiap kali ada perubahan di branch `main` atau dijalankan manual lewat `workflow_dispatch`.

## [2026-12-22] — Pembuatan Diagram UML Use Case & Activity UC-04 serta Audit Aset PNG
- **Diagram UML (`diagrams/uml/use-case.puml`, `diagrams/uml/activity-uc04-reservasi.puml`)**:
  - Membuat `use-case.puml` berisi 3 aktor baku (`Anggota Perpustakaan (Mahasiswa)`, `Petugas Perpustakaan`, `Pengelola Perpustakaan`), 11 *use case* (`UC-01`–`UC-11`), serta relasi `<<include>>` ke `UC-01` untuk seluruh *use case* kecuali `UC-02`.
  - Membuat `activity-uc04-reservasi.puml` dalam format *swimlane* PlantUML 2 jalur (`Mahasiswa` dan `Sistem Perpustakaan`) sesuai Tabel 3.4 dan Tabel 4.2, termasuk validasi login, cek status/denda/kuota maks. 3 eksemplar, cek stok *real-time*, *hold* stok 1 × 24 jam, serta pembatalan otomatis jika melewati batas waktu.
- **Audit Diagram & Aset (`diagrams/uml/activity-uc08-kembali.puml`, `diagrams/uml/erd-sim-perpus.puml`, `laporan/assets/`)**:
  - Memverifikasi ulang `activity-uc08-kembali.puml` (sesuai Tabel 3.8, jatuh tempo 7 hari kalender, denda Rp1.000/hari/eksemplar) dan `erd-sim-perpus.puml` (sinkron 1-ke-1 dengan `supabase/migrations/001_init_schema.sql`).
  - Memeriksa `laporan/assets/`: keenam file PNG (`use-case.png`, `activity-uc04-reservasi.png`, `activity-uc08-kembali.png`, `context-diagram.png`, `dfd-level-0.png`, `dfd-level-1-p3.png`) belum tersedia. Tidak ada isi bab laporan yang diubah.

## [2026-12-22] — Pembaruan Daftar TODO & Rencana BAB V–VI di README
- **Dokumentasi (`README.md`)**: Menambahkan baris status BAB V & BAB VI pada tabel tautan cepat serta bagian **Status & Daftar Pekerjaan yang Belum Ada (TODO)** yang memuat struktur lengkap BAB V (5.1–5.5), BAB VI (6.1–6.3), bagian laporan yang belum lengkap, diagram/aset gambar yang belum tersedia, serta komponen `app/` dan `supabase/functions/` yang belum diinisialisasi.

## [2026-12-22] — Persiapan Repositori GitHub
- **Dokumentasi (`README.md`)**: Menambahkan halaman utama repositori dalam bahasa Indonesia (identitas & anggota Kelompok 4 TIF RP 25A, tautan cepat laporan 00–05, diagram, skema SQL, struktur folder, aturan bisnis baku, panduan edit/ekspor Pandoc, serta panduan penggunaan bersama Antigravity & Git).
- **Konfigurasi (`.gitignore`)**: Menambahkan pola `.temp` umum agar file/folder sementara di luar `supabase/.temp/` juga tidak ikut ter-upload.

## [2026-12-22] — Penyelesaian Catatan Audit Laporan & Penambahan Activity Diagram UC-08
- **Bab II (`laporan/docs/02-bab2-srs.md`)**: Menyelaraskan teks Subbab 2.9 menjadi 3 tingkat prioritas (*High*, *Medium*, *Low*) sesuai Tabel 2.9 dan menghapus komentar `<!-- CATATAN AUDIT -->`.
- **Bab III (`laporan/docs/03-bab3-analisis-sistem.md`)**:
  - Menambahkan Gambar 3.3 (*Activity Diagram* UC-08: Pengembalian Buku & Perhitungan Denda) pada Subbab 3.3 dan menggeser penomoran Gambar 3.4 (*Context Diagram*), Gambar 3.5 (DFD Level 0), dan Gambar 3.6 (DFD Level 1).
  - Merapikan Kamus Data (Subbab 3.7): menyelaraskan `nominal_denda` ke `Rp1.000`, `tanggal_jatuh_tempo` ke `7 hari kalender`, mengubah tipe `tanggal_reservasi`, `tanggal_simpan`, dan `waktu_kirim` ke `TIMESTAMPTZ`, menstandarkan penamaan kolom ke `snake_case`, serta memperbaiki seluruh typo (`penerbit`, `VARCHAR`, `tahun_terbit`, `Reservasi`, `Relasi`, `waktu_kirim`).
- **Diagram UML (`diagrams/uml/activity-uc08-kembali.puml`, `diagrams/uml/erd-sim-perpus.puml`)**: Membuat *Activity Diagram* swimlane PlantUML untuk UC-08 sesuai Tabel 3.8 serta *Entity Relationship Diagram* (Crow's Foot PlantUML) yang sinkron 1-ke-1 dengan `supabase/migrations/001_init_schema.sql`.
- **Daftar Gambar (`laporan/docs/00-sampul-dan-daftar.md`)**: Menambahkan Gambar 3.3 dan menggeser penomoran Gambar 3.4–3.6.
- **Bab IV (`laporan/docs/04-bab4-evaluasi-model.md`)**: Memperbarui rujukan Gambar 3.3–3.6, mengubah `Petugas Perusahaan` menjadi `Petugas Perpustakaan`, merapikan definisi *balancing* DFD Level 0 vs Level 1 di Subbab 4.4 poin 1, mengganti kode `F-01`–`F-12` menjadi `FR-01`–`FR-12` sesuai Tabel 2.4 & RTM, memperbaiki rujukan `Tabel 4.2` menjadi `Tabel 4.3` di Subbab 4.5, serta menghapus seluruh komentar `<!-- CATATAN AUDIT -->`.

## [2026-12-22] — Reorganisasi Workspace All-in-One
- **Struktur baru**: dipisahkan menjadi 4 domain utama: `laporan/`, `diagrams/`, `app/` (React + Vite), dan `supabase/` (PostgreSQL + RLS).
- **Rules modular**: dibuat `laporan-rules.md`, `diagram-rules.md`, `database-rules.md`, dan `react-rules.md` di `.agents/rules/`.
- **Starter kode & DB**: ditambahkan `laporan/scripts/export.ps1`, `app/.env.example`, `app/src/lib/supabaseClient.js`, `supabase/migrations/001_init_schema.sql`, `supabase/migrations/002_rls_policies.sql`, dan `supabase/seed.sql`.
- **Catatan audit laporan yang masih ditandai** (`<!-- CATATAN AUDIT -->` di `laporan/docs/`):
  - Kamus Data (`03-bab3-analisis-sistem.md`): `nominal_denda` masih tertulis `Rp.2.000` (aturan baku & SQL sudah `Rp1.000`); `tanggal_jatuh_Tempo` tertulis `5-7 Hari` (aturan baku & SQL sudah `7 hari kalender`); typo `pnerbit`/`PENERBIT`, `tahub_terbit`, `VARCHAT`, `Reservasu`, `Relassi`, `waktu_ngirim`.
  - Bab IV (`04-bab4-evaluasi-model.md`): Subbab 4.4 poin 2 tertulis `Petugas Perusahaan`; kode lama `F-01`–`F-12` di poin 4.1; definisi Level 0 vs Level 1 di poin 1; rujukan `Tabel 4.2` pada Subbab 4.5 (seharusnya `Tabel 4.3`).
  - Bab III (`03-bab3-analisis-sistem.md`): `Activity Diagram UC-08` belum tersedia di Subbab 3.3.
  - Bab II (`02-bab2-srs.md`): Tabel 2.9 menyebut *No Priority* namun tabel baru memuat 3 kolom.
  - Daftar Pustaka (`05-daftar-pustaka.md`): masih kerangka awal, perlu dilengkapi sesuai ketentuan UTS.
