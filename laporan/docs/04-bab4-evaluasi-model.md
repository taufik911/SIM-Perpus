# BAB IV ANALISIS DAN EVALUASI HASIL PEMODELAN

## 4.1 Kesesuaian Kebutuhan Fungsional dengan Use Case Diagram

Evaluasi kesesuaian kebutuhan fungsional dengan *Use Case Diagram* dilakukan untuk memastikan seluruh kebutuhan pada SRS telah terwakili dalam model sistem. Pemeriksaan ini mengacu pada Tabel 2.4 (*Functional Requirements* FR-01 hingga FR-12), Tabel 2.3 (Hak Akses Aktor), dan Gambar 3.1 (*Use Case Diagram*).

### 1. Pemetaan Kebutuhan Fungsional dan Use Case

Seluruh kebutuhan fungsional (FR-01 hingga FR-12) telah terpetakan ke dalam 11 *use case* (UC-01 hingga UC-11) pada Gambar 3.1.

**Tabel 4.1** Kesesuaian Kebutuhan Fungsional dengan Use Case Diagram

| ID FR | Nama Kebutuhan | ID Use Case | Aktor | Status |
| --- | --- | --- | --- | --- |
| FR-01 | Autentikasi (Login) Pengguna | UC-01: Autentikasi (Login) | Mahasiswa, Petugas, Pengelola | Sesuai |
| FR-02 | Detail Informasi Buku | UC-02: Pencarian Katalog & Detail Buku | Mahasiswa | Sesuai |
| FR-03 | Pencarian Katalog Buku | UC-02: Pencarian Katalog & Detail Buku | Mahasiswa | Sesuai |
| FR-04 | Simpan Buku (Bookmark) | UC-03: Simpan Buku (Bookmark) | Mahasiswa | Sesuai |
| FR-05 | Reservasi Peminjaman Buku Daring | UC-04: Reservasi Peminjaman Buku Daring | Mahasiswa | Sesuai |
| FR-06 | Riwayat & Status Peminjaman Buku | UC-05: Pemantauan Status & Riwayat Pinjam | Mahasiswa | Sesuai |
| FR-07 | Konfirmasi Peminjaman Buku | UC-07: Konfirmasi Reservasi & Peminjaman Buku | Petugas Perpustakaan | Sesuai |
| FR-08 | Pengembalian Buku & Perhitungan Denda | UC-08: Pengembalian Buku & Perhitungan Denda | Petugas Perpustakaan | Sesuai |
| FR-09 | Manajemen Data Anggota | UC-09: Manajemen Data Anggota | Petugas Perpustakaan | Sesuai |
| FR-10 | Manajemen Data Koleksi Buku | UC-10: Manajemen Data Koleksi Buku | Petugas Perpustakaan | Sesuai |
| FR-11 | Pelaporan Statistik Sirkulasi Bulanan | UC-11: Pelaporan Statistik Sirkulasi Bulanan | Pengelola Perpustakaan | Sesuai |
| FR-12 | Layanan Pesan Bantuan (Chat) | UC-06: Layanan Pesan Bantuan (Chat) | Mahasiswa, Petugas | Sesuai |

### 2. Kesesuaian Aktor, Relasi, dan Temuan

- **Kesesuaian Aktor:** Tiga aktor pada Gambar 3.1 (Mahasiswa, Petugas Perpustakaan, dan Pengelola Perpustakaan) telah sesuai dengan pembagian hak akses pada Tabel 2.3 tanpa ada fungsi yang tertukar.
- **Penggabungan Fungsi:** FR-02 dan FR-03 digabungkan menjadi satu ke dalam UC-02 (*Pencarian Katalog & Detail Buku*) karena detail buku diakses langsung dari hasil pencarian katalog.
- **Relasi Autentikasi:** Semua *use case* transaksi dan pengelolaan data (UC-03 hingga UC-11) sudah terhubung dengan relasi `<<include>>` ke UC-01 (*Login*), sedangkan UC-02 tetap terbuka tanpa *login* sesuai Batasan dan Gambaran Umum Sistem.
- **Catatan Penyelarasan:** Penomoran fitur *Chat* pada SRS tercatat sebagai FR-12, namun pada diagram diberi kode UC-06 agar berdekatan dengan fitur Mahasiswa lainnya.

**Hasil Evaluasi:** Berdasarkan pemeriksaan tersebut, *Use Case Diagram* SIM-Perpus telah sesuai dan konsisten dengan seluruh spesifikasi kebutuhan fungsional (FR-01 hingga FR-12) serta pembagian peran aktor pada dokumen SRS.

## 4.2 Konsistensi Use Case dan Activity Diagram

Evaluasi konsistensi *Use Case* dan *Activity Diagram* dilakukan untuk memastikan bahwa alur aktivitas yang dimodelkan sesuai dengan fungsi, aktor, dan hubungan antarkebutuhan yang telah didefinisikan pada *Use Case Diagram*. Pemeriksaan ini mengacu pada Gambar 3.1 *Use Case Diagram*, Gambar 3.2 *Activity Diagram*, serta *Requirements Traceability Matrix* pada Tabel 2.10.

1. **Kesesuaian Cakupan Diagram:** *Activity Diagram* pada Gambar 3.2 memodelkan satu alur utama, yaitu pengajuan reservasi buku daring oleh Mahasiswa (UC-04 dan UC-01 sebagai prasyarat).
2. **Konsistensi Aktor:** Aktor pada UC-04 muncul sebagai *swimlane* "Mahasiswa", sedangkan "Sistem Perpustakaan" merepresentasikan pemrosesan otomatis oleh sistem tanpa menambah aktor eksternal baru.
3. **Konsistensi Relasi Include terhadap UC-01:** Alur dimulai dari aktivitas *login*, validasi autentikasi, dan pengecekan "Login Valid?" sebelum Mahasiswa dapat mengakses menu reservasi.
4. **Konsistensi Alur Utama dan Alur Alternatif:**

**Tabel 4.2** Konsistensi Alur Utama dan Alternatif Use Case dengan Activity Diagram

| No | Ketentuan pada SRS/Use Case | Representasi pada Activity Diagram |
| --- | --- | --- |
| 1 | Login menggunakan NIM dan kata sandi; akses ditolak disertai pesan kesalahan jika data salah (US-01, FR-01) | Aktivitas "Login ke Sistem (NIM)", "Validasi Autentikasi", decision "Login Valid?", dan aktivitas "Melihat Pesan Login Gagal" |
| 2 | Mahasiswa yang berhasil login diarahkan ke halaman utama (US-01) | Aktivitas "Menampilkan Halaman Utama" |
| 3 | Pengecekan stok real-time sebelum reservasi (FR-03, FR-05) | Aktivitas "Pilih Buku & Cek Stok Real Time" |
| 4 | Reservasi tidak dapat dilakukan jika memiliki denda aktif (US-05) | Decision "Bebas Denda & Aktif?" dan aktivitas "Melihat Pesan Denda / Akun Non-Aktif" |
| 5 | Reservasi ditolak dan informasi stok habis ditampilkan jika stok kosong (US-05, Tabel 2.8) | Decision "Stok > 0?" dan aktivitas "Melihat Pesan Stok Habis" |
| 6 | Sistem mencatat reservasi, menahan stok sementara, dan menerbitkan kode reservasi (FR-05, US-05) | Aktivitas "Amankan Stok (Hold) & Simpan Reservasi" dan "Menampilkan Kode & Konfirmasi Reservasi" |
| 7 | Mahasiswa memperoleh bukti atau kode reservasi (US-05) | Aktivitas "Melihat Kode Reservasi & Status Berhasil" |

5. **Konsistensi dengan Data pada Kamus Data:** Validasi memanfaatkan `status_anggota` (data anggota), data denda, `stok` (data koleksi buku), serta `kode_reservasi` dan `status_transaksi` (data reservasi & peminjaman).
6. **Temuan dan Catatan Perbaikan:**
   - *Activity Diagram* saat ini memodelkan UC-04 (Gambar 3.2) dan UC-08 (Gambar 3.3), sedangkan *use case* lainnya dapat ditambahkan pada iterasi berikutnya bila diperlukan.
   - Penamaan aktivitas perlu diseragamkan dengan istilah pada SRS (mis. "Kode Reservasi" dan "Stok Habis").
   - Pembatalan reservasi otomatis setelah melewati batas pengambilan 1 × 24 jam (Batasan Masalah butir 4) belum tampak pada diagram.

## 4.3 Konsistensi Context Diagram dan DFD Level 0

Evaluasi konsistensi *Context Diagram* dan DFD Level 0 dilakukan untuk memastikan bahwa entitas eksternal serta aliran data yang masuk dan keluar dari sistem telah digambarkan secara konsisten. Pemeriksaan ini mengacu pada Gambar 3.4 *Context Diagram* dan Gambar 3.5 DFD Level 0 SIM-Perpus.

1. **Konsistensi Entitas Eksternal:** Ketiga entitas eksternal (Mahasiswa, Petugas Perpustakaan, dan Pengelola Perpustakaan) sama pada kedua diagram.
2. **Konsistensi Aliran Data Mahasiswa:** Data *login* → Proses 1.0; kata kunci pencarian & permintaan *bookmark* → Proses 2.0; permintaan reservasi → Proses 3.0; pesan *chat* → Proses 4.0.
3. **Konsistensi Aliran Data Petugas Perpustakaan:** Data anggota baru → Proses 6.0; data koleksi buku → Proses 7.0; konfirmasi reservasi & data peminjaman → Proses 3.0; data pengembalian & nomor eksemplar → Proses 5.0; balasan *chat* → Proses 4.0.
4. **Konsistensi Aliran Data Pengelola Perpustakaan:** Filter bulan dan tahun → Proses 8.0; keluaran berupa laporan statistik peminjaman dan pengembalian bulanan.
5. **Temuan Penyelarasan Penamaan Aliran Data:**
   - Penamaan data peminjaman dan konfirmasi reservasi dari Petugas Perpustakaan perlu disesuaikan.
   - Keluaran bukti pengembalian dan informasi denda perlu menggunakan istilah yang konsisten.
   - Keluaran konfirmasi pengelolaan data anggota dan koleksi buku perlu diselaraskan dengan *Context Diagram*.
   - Penamaan filter bulan dan tahun laporan perlu dibuat konsisten pada kedua diagram.

## 4.4 Konsistensi DFD Level 0 dan DFD Level 1

### 1. Pengertian dan Tujuan

Konsistensi DFD (*balancing*) berarti DFD Level 1 harus menjaga kesamaan entitas eksternal serta aliran data masukan dan keluaran yang telah digambarkan pada proses induknya di DFD Level 0. Pada DFD Level 0, sistem digambarkan dalam delapan proses utama (1.0 hingga 8.0), sedangkan pada DFD Level 1, Proses **3.0 Reservasi & Peminjaman** diuraikan menjadi empat subproses (**3.1** Validasi Permintaan Reservasi, **3.2** Pemeriksaan Ketersediaan dan Kelayakan Buku, **3.3** Konfirmasi Reservasi dan Peminjaman, serta **3.4** Pencatatan Status dan Riwayat Peminjaman). Dekomposisi tersebut tidak boleh menambah atau menghilangkan entitas eksternal maupun aliran data pada batas Proses 3.0.

Pemeriksaan konsistensi pada SIM-Perpus dilakukan dengan tiga kriteria:
1. Entitas eksternal pada Level 0 dan Level 1 harus sama.
2. Aliran data antara entitas eksternal dan sistem pada Level 0 harus sama dengan gabungan aliran data pada Level 1.
3. *Data store* dan aliran data internal hanya muncul pada Level 1, dan setiap *data store* harus memiliki aliran masuk dan keluar.

### 2. Konsistensi Entitas Eksternal

Level 0 dan Level 1 sama-sama memiliki tiga entitas eksternal, yaitu Mahasiswa (Anggota Perpustakaan), Petugas Perpustakaan, dan Pengelola Perpustakaan.

### 3. Konsistensi Aliran Data

- **Entitas Mahasiswa:** Data login → 1.0; kata kunci & bookmark → 2.0; permintaan reservasi → 3.0; pesan chat → 4.0.
- **Entitas Petugas Perpustakaan:** Konfirmasi reservasi & NIM/eksemplar peminjaman → 3.0; NIM/eksemplar pengembalian → 5.0; data anggota baru → 6.0; data buku → 7.0; balasan chat → 4.0.
- **Entitas Pengelola Perpustakaan:** Filter bulan dan tahun laporan serta laporan statistik peminjaman dan pengembalian bulanan → 8.0.

### 4. Konsistensi Proses dan Data Store

Pemecahan proses berdasarkan kebutuhan fungsional (Tabel 2.4 dan Tabel 2.10):
1. 1.0 Autentikasi (Login) mencakup FR-01 dan US-01.
2. 2.0 Pencarian Katalog, Detail Buku & Bookmark mencakup FR-02, FR-03, FR-04, US-02, US-03, dan US-04.
3. 3.0 Reservasi & Peminjaman Buku mencakup FR-05, FR-06, FR-07, US-05, US-06, dan US-07.
4. 4.0 Layanan Chat mencakup FR-12 dan US-12.
5. 5.0 Pengembalian Buku & Denda mencakup FR-08 dan US-08.
6. 6.0 Pengelolaan Data Anggota mencakup FR-09 dan US-09.
7. 7.0 Pengelolaan Data Koleksi mencakup FR-10 dan US-10.
8. 8.0 Pelaporan Sirkulasi Bulanan mencakup FR-11 dan US-11.

Pemeriksaan *data store*:
- **D1 Data Anggota:** ditulis oleh proses 6.0 dan 1.0, dibaca oleh proses 1.0 dan 3.0.
- **D2 Data Koleksi Buku:** ditulis oleh proses 7.0, 3.0, dan 5.0, dibaca oleh proses 2.0 dan 3.0.
- **D3 Data Reservasi & Peminjaman:** ditulis oleh proses 3.0 dan 5.0, dibaca oleh proses 3.0, 5.0, dan 8.0.
- **D4 Data Bookmark:** ditulis dan dibaca oleh proses 2.0.
- **D5 Data Denda:** ditulis oleh proses 5.0, dibaca oleh proses 3.0.
- **D6 Data Pesan Chat:** ditulis dan dibaca oleh proses 4.0.

### 5. Kesimpulan

DFD Level 1 merupakan penjabaran yang seimbang dari DFD Level 0: entitas eksternal sama, aliran data masuk/keluar terjaga, seluruh subproses mencakup kebutuhan, dan setiap *data store* memiliki aliran masuk dan keluar.

## 4.5 Evaluasi Keterlacakan Kebutuhan

Evaluasi keterlacakan kebutuhan (*requirements traceability*) dilakukan untuk memastikan bahwa seluruh kebutuhan pada dokumen SRS dapat ditelusuri secara dua arah (*forward* dan *backward traceability*) dari spesifikasi kebutuhan, artefak pemodelan analisis, hingga skenario pengujian. Hasil verifikasi disajikan pada Tabel 4.3.

**Tabel 4.3** Evaluasi Keterlacakan Kebutuhan SIM-Perpus

| ID FR & US | Use Case (Gambar 3.1) | Model Proses (DFD & Activity Diagram) | Kasus Uji (Tabel 2.10 & Tabel 2.8) | Status & Catatan Keterlacakan |
| --- | --- | --- | --- | --- |
| FR-01 / US-01 | UC-01 (Autentikasi/Login) | DFD Level 0 (Proses 1.0); Activity Diagram UC-04 (Gambar 3.2) | TC-01, TC-02 (2 skenario pada Tabel 2.8) | Terlacak |
| FR-02 / US-02 | UC-02 (Pencarian Katalog & Detail Buku) | DFD Level 0 (Proses 2.0) | TC-03 (1 skenario pada Tabel 2.8) | Terlacak (digabung bersama FR-03 pada UC-02) |
| FR-03 / US-03 | UC-02 (Pencarian Katalog & Detail Buku) | DFD Level 0 (Proses 2.0) | TC-04 (1 skenario pada Tabel 2.8) | Terlacak (digabung bersama FR-02 pada UC-02) |
| FR-04 / US-04 | UC-03 (Simpan Buku/Bookmark) | DFD Level 0 (Proses 2.0) | TC-05 (1 skenario pada Tabel 2.8) | Terlacak |
| FR-05 / US-05 | UC-04 (Reservasi Peminjaman Buku Daring) | DFD Level 0 (Proses 3.0); DFD Level 1 (Proses 3.1, 3.2); Activity Diagram UC-04 (Gambar 3.2) | TC-06, TC-07 (2 skenario pada Tabel 2.8) | Terlacak |
| FR-06 / US-06 | UC-05 (Pemantauan Status & Riwayat Pinjam) | DFD Level 0 (Proses 3.0); DFD Level 1 (Proses 3.4) | TC-08 (1 skenario pada Tabel 2.8) | Terlacak |
| FR-07 / US-07 | UC-07 (Konfirmasi Reservasi & Peminjaman Buku) | DFD Level 0 (Proses 3.0); DFD Level 1 (Proses 3.3) | TC-09 (1 skenario pada Tabel 2.8) | Terlacak |
| FR-08 / US-08 | UC-08 (Pengembalian Buku & Perhitungan Denda) | DFD Level 0 (Proses 5.0); Activity Diagram UC-08 (Gambar 3.3) | TC-10 (1 skenario pada Tabel 2.8) | Terlacak |
| FR-09 / US-09 | UC-09 (Manajemen Data Anggota) | DFD Level 0 (Proses 6.0) | TC-11, TC-12 (2 skenario pada Tabel 2.8) | Terlacak |
| FR-10 / US-10 | UC-10 (Manajemen Data Koleksi Buku) | DFD Level 0 (Proses 7.0) | TC-13 (1 skenario pada Tabel 2.8) | Terlacak |
| FR-11 / US-11 | UC-11 (Pelaporan Statistik Sirkulasi Bulanan) | DFD Level 0 (Proses 8.0) | TC-14 (1 skenario pada Tabel 2.8) | Terlacak |
| FR-12 / US-12 | UC-06 (Layanan Pesan Bantuan/Chat) | DFD Level 0 (Proses 4.0) | TC-15 (1 skenario pada Tabel 2.8) | Terlacak (penomoran FR-12 dipetakan ke UC-06) |

## 4.6 Kesimpulan

Berdasarkan hasil analisis kebutuhan, penyusunan dokumen *Software Requirements Specification* (SRS), serta pemodelan dan evaluasi sistem pada Sistem Informasi Manajemen Perpustakaan (SIM-Perpus) Universitas Teknologi Bandung, dapat ditarik beberapa kesimpulan sebagai berikut:

1. Kendala operasional pada layanan perpustakaan—seperti ketidakpastian stok dan lokasi rak, belum adanya fitur reservasi *online*, sulitnya memantau jatuh tempo secara mandiri, serta lambatnya pencatatan sirkulasi dan laporan bulanan—telah dianalisis melalui wawancara, kuesioner, dan observasi. Hasilnya dirumuskan menjadi 12 Kebutuhan Fungsional (FR-01 hingga FR-12), 5 Kebutuhan Nonfungsional (NF-01 hingga NF-05), serta 12 *User Story* (US-01 hingga US-12) lengkap dengan *Acceptance Criteria* dan skenario pengujian (*Given-When-Then*).
2. Penerapan Model *Agile* yang didukung pembuatan *prototype* antarmuka di tahap awal dinilai paling sesuai untuk pengembangan SIM-Perpus. Metode ini memudahkan penyesuaian alur layanan secara bertahap pada setiap *sprint*, membantu memastikan tampilan tetap responsif di *smartphone* maupun laptop, serta mempermudah pembagian tugas tim.
3. Seluruh kebutuhan dalam SRS telah dimodelkan secara konsisten ke dalam beberapa diagram analisis, yaitu:
   - *Use Case Diagram* (Gambar 3.1) yang mencakup 3 aktor (Anggota Perpustakaan/Mahasiswa, Petugas Perpustakaan, dan Pengelola Perpustakaan) serta 11 *Use Case* (UC-01 hingga UC-11).
   - *Activity Diagram* (Gambar 3.2 dan Gambar 3.3) yang menggambarkan alur kerja serta pengecekan validasi pada proses reservasi buku *online* (UC-04) serta pengembalian buku dan perhitungan denda (UC-08).
   - *Context Diagram* (Gambar 3.4), DFD Level 0 (Gambar 3.5) yang membagi sistem menjadi 8 proses utama (1.0 hingga 8.0) dan 6 *data store* (D1 hingga D6), DFD Level 1 (Gambar 3.6) yang merinci proses 3.0 (*Reservasi & Peminjaman Buku*) menjadi 4 subproses (3.1 hingga 3.4), serta Kamus Data (*Data Dictionary*) yang menjelaskan struktur atribut penyimpanan data.
4. Hasil evaluasi pada Bab IV menunjukkan bahwa pemodelan SIM-Perpus sudah sesuai dengan kebutuhan fungsional serta menjaga keseimbangan aliran data (*balancing*) antar-diagram, meskipun masih perlu penyelarasan kecil pada beberapa nama label aliran data. Selain itu, keterlacakan kebutuhan pada *Requirements Traceability Matrix* (RTM) telah terhubung dari kebutuhan pengguna hingga skenario pengujian (TC-01 hingga TC-15), sehingga dokumen ini siap digunakan sebagai acuan pada tahap perancangan basis data dan implementasi sistem.
