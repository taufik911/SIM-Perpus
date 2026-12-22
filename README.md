# SIM-Perpus — Sistem Informasi Manajemen Perpustakaan

Repositori *all-in-one* proyek mata kuliah **Rekayasa Perangkat Lunak (3 SKS)** — **Departemen Teknik Informatika, Universitas Teknologi Bandung (2026)**.

- **Dosen Pengampu**: Dwi Rizki Bramantio, S.T., M.T.
- **Model Proses**: **Agile** didukung pembuatan *prototype* antarmuka di tahap awal.
- **Tech Stack**: **React (Vite)** + **Supabase (PostgreSQL, Auth, RLS)** + **PlantUML / Draw.io** + **Markdown / Pandoc**.

## Anggota Kelompok 4 TIF RP 25A

| No | Nama | NIM |
| --- | --- | --- |
| 1 | Muhammad Dzikri Awaludin | `25552011251` |
| 2 | Rena Lidia | `25552011187` |
| 3 | Salman Ananda Yustie | `25552011100` |
| 4 | Taufik Hidayat | `25552011096` |
| 5 | Wafi Muhammad Zain | `25552011290` |

## Tautan Cepat Laporan & Dokumentasi

| Bagian | File | Keterangan |
| --- | --- | --- |
| Sampul & Daftar | [00-sampul-dan-daftar.md](laporan/docs/00-sampul-dan-daftar.md) | Sampul, Daftar Isi, Daftar Tabel, Daftar Gambar |
| BAB I | [01-bab1-pendahuluan.md](laporan/docs/01-bab1-pendahuluan.md) | Pendahuluan & Pemilihan Model Proses |
| BAB II | [02-bab2-srs.md](laporan/docs/02-bab2-srs.md) | *Software Requirements Specification* (SRS), User Story, Prioritas & RTM |
| BAB III | [03-bab3-analisis-sistem.md](laporan/docs/03-bab3-analisis-sistem.md) | Use Case, Activity, Context, DFD & Kamus Data |
| BAB IV | [04-bab4-evaluasi-model.md](laporan/docs/04-bab4-evaluasi-model.md) | Analisis & Evaluasi Hasil Pemodelan |
| BAB V | *(Belum dibuat)* | Perancangan Arsitektur, Data, dan Deployment |
| BAB VI | *(Belum dibuat)* | Aspek Kualitas, Keputusan Desain, dan Roadmap Pengembangan |
| Daftar Pustaka | [05-daftar-pustaka.md](laporan/docs/05-daftar-pustaka.md) | Referensi laporan *(masih kerangka awal)* |
| Riwayat Perubahan | [changelog.md](changelog.md) | Catatan perubahan lintas laporan, diagram, DB & aplikasi |
| Panduan Proyek | [AGENTS.md](AGENTS.md) | Konteks, aturan bisnis baku & panduan kerja agen |

### Diagram & Skema Basis Data

- [activity-uc08-kembali.puml](diagrams/uml/activity-uc08-kembali.puml) — *Activity Diagram* UC-08 (PlantUML *swimlane*)
- [erd-sim-perpus.puml](diagrams/uml/erd-sim-perpus.puml) — ERD SIM-Perpus (PlantUML Crow's Foot)
- [001_init_schema.sql](supabase/migrations/001_init_schema.sql) — Skema awal PostgreSQL (ENUM, tabel, relasi, *constraint*)
- [002_rls_policies.sql](supabase/migrations/002_rls_policies.sql) — Kebijakan *Row Level Security* (RLS) Supabase
- [seed.sql](supabase/seed.sql) — Data awal (*seed*) pengujian

## Struktur Folder

```text
sim-perpus/
├── .agents/rules/       # Aturan modular untuk Antigravity (laporan, diagram, database, react)
├── app/                 # Aplikasi web React (Vite) & integrasi Supabase
│   ├── public/          # Aset statis publik
│   └── src/             # Kode sumber (components, context, hooks, lib, pages, services, styles, utils)
├── diagrams/            # Sumber diagram bersama
│   ├── dfd/             # Context Diagram & DFD (.drawio)
│   └── uml/             # Diagram OMG UML 2.5.1 PlantUML (.puml)
├── laporan/             # Seluruh berkas laporan RPL
│   ├── assets/          # Gambar diagram hasil ekspor (.png)
│   ├── data/            # Data pendukung laporan
│   ├── docs/            # Naskah bab laporan (00–05) & lampiran/
│   ├── output/          # Hasil ekspor Word (.docx) / PDF
│   ├── scripts/         # Skrip ekspor otomatis (export.ps1)
│   └── templates/       # Template Word opsional (template.docx)
├── supabase/            # Migrasi SQL, kebijakan RLS, seed.sql & functions/
├── AGENTS.md            # Single source of truth aturan bisnis & panduan agen
├── changelog.md         # Log perubahan proyek
└── README.md            # Halaman utama repositori ini
```

## Aturan Bisnis Baku (Single Source of Truth)

- **3 Aktor RBAC**: `Anggota Perpustakaan (Mahasiswa)`, `Petugas Perpustakaan`, `Pengelola Perpustakaan`.
- **Jenis Koleksi**: buku fisik, jurnal cetak, dan referensi skripsi (memiliki *call number*, lokasi rak, dan nomor eksemplar unik).
- **Batas Pinjam Maksimal**: **3 eksemplar** per anggota.
- **Masa Pinjam Standar**: **7 hari kalender**.
- **Batas Pengambilan Reservasi (*Hold*)**: **1 × 24 jam** (batal otomatis jika lewat).
- **Denda Keterlambatan**: **Rp1.000 per hari per eksemplar**.
- **Di Luar Ruang Lingkup**: tidak ada *payment gateway* pembayaran denda dan tidak ada layanan pengiriman buku ke alamat mahasiswa.

## Status & Daftar Pekerjaan yang Belum Ada (TODO)

Bagian ini merangkum bab laporan, diagram, aset, serta komponen aplikasi/backend yang **belum tersedia** di repositori saat ini agar mudah dipantau bersama Kelompok 4.

### 1. Rencana BAB V & BAB VI Laporan

- [ ] **BAB V — Perancangan Arsitektur, Data, dan Deployment**
  - [ ] 5.1 Pendekatan Arsitektur Perangkat Lunak
  - [ ] 5.2 Diagram Arsitektur Aplikasi
  - [ ] 5.3 Pemetaan Komponen / Modul Utama Aplikasi
  - [ ] 5.4 Perancangan Data (*Entity Relationship Diagram* / ERD)
  - [ ] 5.5 Rancangan Lingkungan Deployment
- [ ] **BAB VI — Aspek Kualitas, Keputusan Desain, dan Roadmap Pengembangan**
  - [ ] 6.1 Tiga Aspek Kualitas Perangkat Lunak Utama
  - [ ] 6.2 Keputusan Desain Utama dan Alasannya
  - [ ] 6.3 Roadmap Pekerjaan Selanjutnya (Pertemuan 10 menuju UAS)

> **Catatan**: Setelah file BAB V dan BAB VI dibuat di [laporan/docs/](laporan/docs/), sesuaikan urutan penomoran dengan [05-daftar-pustaka.md](laporan/docs/05-daftar-pustaka.md), perbarui Daftar Isi/Tabel/Gambar di [00-sampul-dan-daftar.md](laporan/docs/00-sampul-dan-daftar.md), dan tambahkan kedua file tersebut ke array `$docs` di [export.ps1](laporan/scripts/export.ps1).

### 2. Bagian Laporan yang Masih Perlu Dilengkapi

- [ ] [05-daftar-pustaka.md](laporan/docs/05-daftar-pustaka.md) — masih kerangka awal; perlu dilengkapi referensi buku/jurnal/dokumentasi yang dipakai (mis. Pressman, Sommerville, OMG UML 2.5.1, SLiMS).
- [ ] [03-bab3-analisis-sistem.md](laporan/docs/03-bab3-analisis-sistem.md) (Subbab 3.7 Kamus Data) — belum mencantumkan tabel `staf`, dan tabel `Anggota` masih mencantumkan kolom `password` (perlu diselaraskan penuh dengan [001_init_schema.sql](supabase/migrations/001_init_schema.sql), termasuk `auth_user_id`, `batas_ambil_reservasi`, `tarif_per_hari`, dan `created_at`).
- [ ] `laporan/templates/template.docx` — template Word dengan format A4, Times New Roman 12 pt, spasi 1,5, margin 4-3-3-3 cm belum tersedia.
- [ ] `laporan/docs/lampiran/` & `laporan/data/` — masih kosong (jika ada instrumen kuesioner/wawancara/data uji yang dilampirkan).
- [ ] `laporan/output/` — belum berisi hasil ekspor akhir Word (`.docx`) maupun PDF.

### 3. Diagram & Aset Gambar

- [ ] [diagrams/uml/](diagrams/uml/) — belum ada `use-case.puml` dan `activity-uc04-reservasi.puml` (sudah dirujuk di BAB III), serta sumber diagram arsitektur aplikasi untuk BAB V (Subbab 5.2).
- [ ] [diagrams/dfd/](diagrams/dfd/) — belum ada `context-diagram.drawio`, `dfd-level-0.drawio`, dan `dfd-level-1-p3.drawio` (sudah dirujuk di BAB III).
- [ ] [laporan/assets/](laporan/assets/) — belum ada gambar hasil render PNG (`use-case.png`, `activity-uc04-reservasi.png`, `activity-uc08-kembali.png`, `context-diagram.png`, `dfd-level-0.png`, `dfd-level-1-p3.png`, `erd-sim-perpus.png`, dan diagram arsitektur aplikasi).

### 4. Aplikasi Web (`app/`) & Backend (`supabase/`)

- [ ] [app/](app/) — proyek React (Vite) belum diinisialisasi (`package.json`, konfigurasi Vite, *routing*, dan implementasi halaman di `app/src/pages/` untuk `public/`, `anggota/`, `petugas/`, dan `pengelola/` serta `components/`, `context/`, `hooks/`, `services/`, `styles/`, `utils/`).
- [ ] [supabase/functions/](supabase/functions/) — belum ada *Edge Function* / mekanisme terjadwal untuk pembatalan otomatis reservasi daring (*hold*) yang melewati batas **1 × 24 jam**.

## Panduan Singkat

### 1. Cara Edit Laporan

1. Pastikan sudah menjalankan `git pull` sebelum mulai mengedit agar selalu memakai versi terbaru.
2. Edit naskah Markdown langsung di folder [laporan/docs/](laporan/docs/) menggunakan VS Code, editor Markdown, atau langsung lewat antarmuka GitHub.
3. Jaga konsistensi kode (`FR-xx`, `NF-xx`, `US-xx`, `UC-xx`, `TC-xx`), nama aktor baku, serta penomoran tabel/gambar sesuai [laporan-rules.md](.agents/rules/laporan-rules.md).
4. Jika mengubah aturan bisnis atau kebutuhan fungsional, periksa dampaknya ke bab lain, diagram ([diagrams/](diagrams/)), skema ([supabase/](supabase/)), dan aplikasi ([app/](app/)).
5. Catat setiap perubahan selesai di [changelog.md](changelog.md) (tanggal, domain/file, ringkasan).
6. Format dokumen target (sesuai ketentuan UTS UTB): kertas **A4**, font **Times New Roman 12 pt**, spasi **1,5**, margin **kiri 4 cm; atas, kanan, bawah 3 cm**.

### 2. Cara Ekspor Laporan ke Word (.docx) & PDF

Pastikan **Pandoc** sudah terpasang di komputer, lalu jalankan skrip [export.ps1](laporan/scripts/export.ps1) dari **root folder** proyek:

```powershell
powershell -ExecutionPolicy Bypass -File laporan/scripts/export.ps1
```

- Output akan tersimpan di `laporan/output/Laporan-RPL-SIM-Perpus.docx`.
- Jika ingin menggunakan format/styling khusus (A4, Times New Roman, margin 4-3-3-3), letakkan file template Word di `laporan/templates/template.docx`; skrip akan otomatis memakainya lewat opsi `--reference-doc`.
- Untuk menghasilkan **PDF**, buka file `.docx` hasil ekspor di Microsoft Word atau LibreOffice Writer lalu simpan/ekspor sebagai PDF ke `laporan/output/`.
- Untuk merender gambar diagram `.puml` atau `.drawio`, simpan file PNG ke `laporan/assets/` agar otomatis ikut termuat saat ekspor (`--resource-path="laporan/docs;laporan/assets"`).

### 3. Cara Menggunakan Repo Bersama Antigravity

1. Clone repositori lalu buka **root folder** `sim-perpus/` di Antigravity agar [AGENTS.md](AGENTS.md) dan aturan modular di `.agents/rules/` otomatis terbaca:
   - [laporan-rules.md](.agents/rules/laporan-rules.md) — saat mengedit/mengaudit laporan RPL.
   - [diagram-rules.md](.agents/rules/diagram-rules.md) — saat membuat/mengubah diagram UML atau DFD.
   - [database-rules.md](.agents/rules/database-rules.md) — saat mengubah skema PostgreSQL, migrasi, atau RLS.
   - [react-rules.md](.agents/rules/react-rules.md) — saat membangun/merefactor kode React di `app/`.
2. Sebutkan domain atau file yang ingin dikerjakan di prompt (misalnya: *"Audit konsistensi FR-xx di laporan/docs/02-bab2-srs.md"* atau *"Sinkronkan ERD dengan migrasi SQL terbaru"*).
3. Untuk perubahan besar lintas folder, minta agen menampilkan rencana daftar file yang akan diubah terlebih dahulu, lalu tinjau *diff* sebelum `git commit` dan `git push`.

### 4. Alur Kolaborasi Git Kelompok

```powershell
git pull origin main
# ... lakukan edit laporan / diagram / kode ...
git status
git add .
git commit -m "Ringkasan perubahan yang jelas"
git push origin main
```

> **Catatan keamanan**: Jangan pernah meng-commit file `app/.env` yang berisi kredensial Supabase. Gunakan [app/.env.example](app/.env.example) sebagai acuan variabel lingkungan.
