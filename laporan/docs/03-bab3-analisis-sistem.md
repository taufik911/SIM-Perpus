# BAB III ANALISIS SISTEM

## 3.1 Use Case Diagram

*Use Case Diagram* digunakan untuk menggambarkan interaksi fungsional antara aktor eksternal dan sistem SIM-Perpus berdasarkan spesifikasi kebutuhan yang telah ditetapkan pada Bab II. Pemodelan ini memetakan batas ruang lingkup sistem (*system boundary*), hak akses masing-masing aktor, serta keterkaitan antarproses layanan utama.

Dalam pemodelan ini terdapat tiga aktor utama—yaitu Anggota Perpustakaan (Mahasiswa), Petugas Perpustakaan, dan Pengelola Perpustakaan—yang berinteraksi dengan 11 *use case* (UC-01 hingga UC-11). Seluruh fitur yang mengubah atau mengakses data personal dan operasional memiliki relasi ketergantungan (`<<include>>`) terhadap UC-01 (Autentikasi / Login) untuk memastikan validasi hak akses pengguna sebelum layanan dijalankan. Sementara itu, UC-02 (Pencarian Katalog & Detail Buku) dapat diakses langsung oleh mahasiswa secara publik tanpa harus melakukan *login* terlebih dahulu.

**Gambar 3.1** *Use Case Diagram* Sistem Informasi Manajemen Perpustakaan (SIM-Perpus)

`![Use Case Diagram](../assets/use-case.png)` *(sumber: `../../diagrams/uml/use-case.puml`)*

**Penjelasan Use Case Diagram**

Berdasarkan Gambar 3.1, pembagian fungsi sistem untuk setiap aktor dijelaskan sebagai berikut:

1. **Anggota Perpustakaan (Mahasiswa):** Memiliki akses langsung ke pencarian katalog serta detail informasi buku dan lokasi rak (UC-02) tanpa perlu *login*. Setelah terautentikasi melalui UC-01, mahasiswa dapat menyimpan koleksi ke daftar bacaan pribadi (UC-03), mengajukan atau membatalkan reservasi peminjaman buku daring (UC-04), memantau daftar pinjaman aktif beserta jatuh tempo dan riwayat peminjaman (UC-05), serta mengirim pesan konsultasi kepada petugas melalui layanan *chat* bantuan (UC-06).
2. **Petugas Perpustakaan:** Wajib terautentikasi melalui UC-01 untuk mengakses panel operasional. Petugas bertanggung jawab merespons pesan bantuan mahasiswa (UC-06), memverifikasi kode reservasi maupun mencatat peminjaman langsung (UC-07), memproses pengembalian buku sekaligus perhitungan denda otomatis (UC-08), mengelola pendaftaran dan pembaruan data anggota (UC-09), serta mengelola data inventaris koleksi dan eksemplar buku (UC-10).
3. **Pengelola Perpustakaan:** Wajib terautentikasi melalui UC-01 untuk mengakses modul pelaporan manajerial (UC-11), yaitu melihat rekapitulasi statistik peminjaman, pengembalian, dan denda bulanan berdasarkan filter periode tertentu serta mengunduh atau mencetak laporan tersebut.

## 3.2 Deskripsi/Skenario Use Case

Deskripsi skenario *use case* menjabarkan rincian interaksi langkah demi langkah antara aktor eksternal dan sistem SIM-Perpus untuk setiap proses fungsional yang digambarkan pada Gambar 3.1 (UC-01 hingga UC-11). Penjabaran ini mencakup aktor yang terlibat, kondisi awal (*pre-condition*), alur utama (*main flow*), alur alternatif/pengecualian (*alternative flow*), serta kondisi akhir (*post-condition*) yang menjadi acuan dalam penyusunan skenario pengujian sistem.

**Tabel 3.1** Skenario Use Case UC-01: Autentikasi (Login)

| Komponen | Deskripsi |
| --- | --- |
| Kode & Nama Use Case | UC-01: Autentikasi (Login) |
| Aktor | Anggota Perpustakaan (Mahasiswa), Petugas Perpustakaan, Pengelola Perpustakaan |
| Deskripsi Singkat | Proses verifikasi identitas dan hak akses pengguna sebelum masuk ke ruang kerja sistem sesuai peran masing-masing. |
| Pre-Condition | Pengguna telah memiliki akun aktif yang terdaftar di basis data sistem dan berada pada halaman Login. |
| Alur Utama (*Main Flow*) | 1. Pengguna membuka halaman Login SIM-Perpus.<br>2. Pengguna memasukkan kredensial berupa ID (NIM untuk mahasiswa atau Username untuk petugas/pengelola) dan Kata Sandi.<br>3. Pengguna menekan tombol Login.<br>4. Sistem memvalidasi kecocokan ID, kata sandi terenkripsi (*hash*), dan status keaktifan akun pada data anggota/pengguna.<br>5. Sistem mengidentifikasi peran pengguna (*Role-Based Access Control*) dan mengarahkan pengguna ke halaman utama (*dashboard*) sesuai hak aksesnya. |
| Alur Alternatif (*Alternative Flow*) | A1. Kredensial Salah atau Kosong: Jika ID atau kata sandi tidak cocok maupun kolom dibiarkan kosong, sistem menolak akses dan menampilkan pesan peringatan kesalahan login.<br>A2. Akun Non-Aktif: Jika status akun pengguna berstatus Non-Aktif, sistem menolak akses dan mengarahkan pengguna untuk menghubungi petugas perpustakaan. |
| Post-Condition | Sesi pengguna tercatat aktif dan pengguna dapat mengakses fitur-fitur sesuai wewenang perannya. |

**Tabel 3.2** Skenario Use Case UC-02: Pencarian Katalog & Detail Buku

| Komponen | Deskripsi |
| --- | --- |
| Kode & Nama Use Case | UC-02: Pencarian Katalog & Detail Buku |
| Aktor | Anggota Perpustakaan (Mahasiswa) |
| Deskripsi Singkat | Proses penelusuran koleksi perpustakaan (buku fisik, jurnal, dan referensi skripsi) berdasarkan kata kunci serta penampilan informasi bibliografi lengkap dan stok aktual. |
| Pre-Condition | Pengguna mengakses halaman katalog SIM-Perpus (dapat dilakukan tanpa maupun sesudah login). |
| Alur Utama (*Main Flow*) | 1. Mahasiswa membuka halaman Katalog Koleksi.<br>2. Mahasiswa mengetikkan kata kunci (judul, pengarang, atau kategori) pada kolom pencarian lalu menekan tombol Cari.<br>3. Sistem melakukan kueri ke data koleksi buku dan menampilkan daftar hasil yang relevan beserta status ketersediaan stok secara *real-time*.<br>4. Mahasiswa memilih dan menekan salah satu judul buku dari daftar hasil.<br>5. Sistem menampilkan halaman Detail Buku yang memuat judul, penulis, penerbit, tahun terbit, nomor panggil (*call number*), lokasi rak, serta jumlah eksemplar yang tersedia. |
| Alur Alternatif (*Alternative Flow*) | A1. Koleksi Tidak Ditemukan: Jika kata kunci tidak cocok dengan data koleksi mana pun, sistem menampilkan pemberitahuan bahwa koleksi tidak ditemukan. |
| Post-Condition | Mahasiswa memperoleh informasi rinci mengenai ketersediaan stok dan letak rak fisik buku yang dicari. |

**Tabel 3.3** Skenario Use Case UC-03: Simpan Buku (Bookmark)

| Komponen | Deskripsi |
| --- | --- |
| Kode & Nama Use Case | UC-03: Simpan Buku (Bookmark) |
| Aktor | Anggota Perpustakaan (Mahasiswa) |
| Relasi Include | `<<include>>` UC-01: Autentikasi (Login) |
| Deskripsi Singkat | Proses menyimpan koleksi buku pilihan ke dalam daftar simpanan pribadi mahasiswa agar mudah diakses kembali. |
| Pre-Condition | Mahasiswa sudah berhasil login ke sistem dan sedang melihat daftar katalog atau halaman detail buku. |
| Alur Utama (*Main Flow*) | 1. Mahasiswa menekan tombol Simpan / Bookmark pada buku yang diinginkan.<br>2. Sistem memvalidasi sesi akun dan menyimpan relasi ID buku serta NIM mahasiswa ke dalam data bookmark.<br>3. Sistem menampilkan notifikasi bahwa buku berhasil ditambahkan ke daftar simpanan.<br>4. Mahasiswa membuka menu Daftar Bookmark untuk melihat koleksi yang telah disimpan atau menekan tombol Hapus untuk mengeluarkannya dari daftar. |
| Alur Alternatif (*Alternative Flow*) | A1. Buku Sudah Tersimpan: Jika buku sudah ada di daftar bookmark mahasiswa, sistem menampilkan informasi bahwa buku tersebut telah tersimpan sebelumnya. |
| Post-Condition | Daftar simpanan pribadi (*bookmark*) mahasiswa terbarui di dalam basis data. |

**Tabel 3.4** Skenario Use Case UC-04: Reservasi Peminjaman Buku Daring

| Komponen | Deskripsi |
| --- | --- |
| Kode & Nama Use Case | UC-04: Reservasi Peminjaman Buku Daring |
| Aktor | Anggota Perpustakaan (Mahasiswa) |
| Relasi Include | `<<include>>` UC-01: Autentikasi (Login) |
| Deskripsi Singkat | Proses pemesanan buku secara daring oleh mahasiswa untuk mengamankan stok sementara waktu sebelum diambil fisik ke perpustakaan. |
| Pre-Condition | Mahasiswa sudah login, berstatus anggota aktif, tidak memiliki denda keterlambatan aktif, serta belum mencapai batas maksimal peminjaman (3 eksemplar). |
| Alur Utama (*Main Flow*) | 1. Mahasiswa membuka halaman detail buku yang memiliki stok tersedia (stok > 0).<br>2. Mahasiswa menekan tombol Reservasi dan mengonfirmasi pengajuan.<br>3. Sistem memeriksa kelayakan akun mahasiswa (status aktif, bebas denda, dan kuota pinjam) serta memverifikasi ketersediaan stok aktual.<br>4. Sistem mencatat transaksi reservasi baru, mengurangi jumlah stok tersedia sementara (*hold*) selama maksimal 1 × 24 jam, dan menerbitkan Kode Reservasi Digital.<br>5. Sistem menampilkan bukti dan kode reservasi kepada mahasiswa. |
| Alur Alternatif (*Alternative Flow*) | A1. Memiliki Denda atau Akun Non-Aktif: Jika mahasiswa masih memiliki tanggungan denda atau akun berstatus Non-Aktif, sistem menolak pengajuan dan menampilkan pesan peringatan.<br>A2. Stok Buku Kosong: Jika stok buku habis (stok = 0), tombol reservasi dinonaktifkan atau sistem menampilkan pesan bahwa stok sedang habis.<br>A3. Batas Waktu Pengambilan Terlewati: Apabila buku tidak diambil hingga melewati batas 1 × 24 jam, sistem otomatis membatalkan reservasi dan mengembalikan jumlah stok tersedia. |
| Post-Condition | Transaksi reservasi tersimpan dengan status Reservasi, stok buku berkurang sementara, dan mahasiswa memperoleh kode reservasi. |

**Tabel 3.5** Skenario Use Case UC-05: Pemantauan Status & Riwayat Pinjam

| Komponen | Deskripsi |
| --- | --- |
| Kode & Nama Use Case | UC-05: Pemantauan Status & Riwayat Pinjam |
| Aktor | Anggota Perpustakaan (Mahasiswa) |
| Relasi Include | `<<include>>` UC-01: Autentikasi (Login) |
| Deskripsi Singkat | Proses menampilkan daftar buku yang sedang aktif dipinjam, batas tanggal jatuh tempo, estimasi denda, serta arsip riwayat peminjaman terdahulu. |
| Pre-Condition | Mahasiswa sudah berhasil login ke akunnya. |
| Alur Utama (*Main Flow*) | 1. Mahasiswa memilih menu Status & Riwayat Peminjaman.<br>2. Sistem mengambil data transaksi reservasi dan peminjaman berdasarkan NIM mahasiswa.<br>3. Sistem menampilkan daftar pinjaman aktif beserta informasi judul buku, tanggal pinjam, tanggal jatuh tempo (7 hari kalender), dan status keterlambatan.<br>4. Mahasiswa dapat beralih ke tab/bagian riwayat untuk melihat seluruh transaksi peminjaman yang telah selesai. |
| Alur Alternatif (*Alternative Flow*) | A1. Belum Ada Transaksi: Jika mahasiswa belum pernah melakukan peminjaman, sistem menampilkan pesan bahwa belum ada data transaksi peminjaman. |
| Post-Condition | Mahasiswa mengetahui status pinjaman aktif, batas waktu pengembalian, serta riwayat sirkulasinya. |

**Tabel 3.6** Skenario Use Case UC-06: Layanan Pesan Bantuan (Chat)

| Komponen | Deskripsi |
| --- | --- |
| Kode & Nama Use Case | UC-06: Layanan Pesan Bantuan (Chat) |
| Aktor | Anggota Perpustakaan (Mahasiswa), Petugas Perpustakaan |
| Relasi Include | `<<include>>` UC-01: Autentikasi (Login) |
| Deskripsi Singkat | Proses komunikasi pesan teks dua arah secara daring antara mahasiswa dan petugas perpustakaan terkait pertanyaan koleksi atau layanan. |
| Pre-Condition | Mahasiswa maupun petugas sudah berhasil login ke sistem sesuai peran masing-masing. |
| Alur Utama (*Main Flow*) | 1. Mahasiswa membuka menu Chat Bantuan, menuliskan pertanyaan terkait koleksi/layanan, lalu menekan tombol Kirim.<br>2. Sistem menyimpan pesan beserta waktu kirim ke data pesan chat dan menampilkannya pada ruang percakapan.<br>3. Petugas membuka panel Pesan Masuk, memilih percakapan dari mahasiswa terkait, menuliskan jawaban, lalu menekan tombol Balas.<br>4. Sistem menyimpan balasan petugas dan menampilkannya secara kronologis pada tampilan chat mahasiswa dan petugas. |
| Alur Alternatif (*Alternative Flow*) | A1. Pesan Kosong: Jika pengguna menekan tombol kirim tanpa mengisi teks pesan, sistem menahan pengiriman pesan. |
| Post-Condition | Riwayat percakapan bantuan antara mahasiswa dan petugas tersimpan secara kronologis di basis data. |

**Tabel 3.7** Skenario Use Case UC-07: Konfirmasi Reservasi & Peminjaman Buku

| Komponen | Deskripsi |
| --- | --- |
| Kode & Nama Use Case | UC-07: Konfirmasi Reservasi & Peminjaman Buku |
| Aktor | Petugas Perpustakaan |
| Relasi Include | `<<include>>` UC-01: Autentikasi (Login) |
| Deskripsi Singkat | Proses verifikasi kode reservasi oleh petugas saat pengambilan fisik di meja layanan maupun pencatatan transaksi peminjaman langsung. |
| Pre-Condition | Petugas sudah login ke panel operasional; mahasiswa datang ke meja layanan dengan membawa kode reservasi atau NIM dan buku fisik. |
| Alur Utama (*Main Flow*) | 1. Petugas membuka menu Sirkulasi Peminjaman / Daftar Reservasi.<br>2. Petugas mencari pengajuan berdasarkan Kode Reservasi atau NIM mahasiswa.<br>3. Petugas mencocokkan fisik buku (nomor eksemplar) dan identitas peminjam.<br>4. Petugas menekan tombol Konfirmasi Peminjaman.<br>5. Sistem mengubah status transaksi menjadi Dipinjam, mencatat tanggal pinjam resmi, dan menetapkan tanggal jatuh tempo 7 hari kalender ke depan. |
| Alur Alternatif (*Alternative Flow*) | A1. Peminjaman Langsung (Tanpa Reservasi Daring): Petugas menginput NIM dan nomor eksemplar buku pada formulir pinjam langsung; sistem memvalidasi kuota pinjam dan status bebas denda sebelum menyimpan transaksi.<br>A2. Kode Reservasi Kedaluwarsa/Tidak Ditemukan: Sistem menampilkan pesan bahwa kode reservasi tidak valid atau telah melewati batas waktu 1 × 24 jam. |
| Post-Condition | Transaksi peminjaman resmi tercatat aktif di basis data dengan tanggal jatuh tempo yang telah ditetapkan. |

**Tabel 3.8** Skenario Use Case UC-08: Pengembalian Buku & Perhitungan Denda

| Komponen | Deskripsi |
| --- | --- |
| Kode & Nama Use Case | UC-08: Pengembalian Buku & Perhitungan Denda |
| Aktor | Petugas Perpustakaan |
| Relasi Include | `<<include>>` UC-01: Autentikasi (Login) |
| Deskripsi Singkat | Proses pencatatan pengembalian buku pinjaman, perhitungan denda keterlambatan otomatis, dan pembaruan stok buku kembali tersedia. |
| Pre-Condition | Petugas sudah login ke sistem dan terdapat transaksi peminjaman berstatus Dipinjam. |
| Alur Utama (*Main Flow*) | 1. Petugas membuka menu Pengembalian Buku.<br>2. Petugas memasukkan NIM peminjam atau kode/nomor eksemplar buku yang dikembalikan.<br>3. Sistem menampilkan rincian peminjaman aktif dan membandingkan tanggal pengembalian aktual dengan tanggal jatuh tempo.<br>4. Jika pengembalian tepat waktu (tidak melewati jatuh tempo), sistem menetapkan denda sebesar Rp0.<br>5. Petugas menekan tombol Proses Pengembalian.<br>6. Sistem mengubah status transaksi menjadi Selesai, mencatat tanggal kembali aktual, serta menambah kembali stok buku tersedia (+1). |
| Alur Alternatif (*Alternative Flow*) | A1. Pengembalian Terlambat: Jika tanggal kembali melewati tanggal jatuh tempo, sistem menghitung selisih hari keterlambatan dan menampilkan nominal denda otomatis (Rp1.000 per hari per eksemplar). Petugas memverifikasi pembayaran denda di meja layanan sebelum menyelesaikan transaksi pengembalian. |
| Post-Condition | Status peminjaman berubah menjadi Selesai, catatan denda (jika ada) tersimpan, dan stok buku kembali bertambah. |

**Tabel 3.9** Skenario Use Case UC-09: Manajemen Data Anggota

| Komponen | Deskripsi |
| --- | --- |
| Kode & Nama Use Case | UC-09: Manajemen Data Anggota |
| Aktor | Petugas Perpustakaan |
| Relasi Include | `<<include>>` UC-01: Autentikasi (Login) |
| Deskripsi Singkat | Proses pengelolaan data keanggotaan mahasiswa meliputi pendaftaran anggota baru, pembaruan profil, dan pengaturan status keaktifan akun. |
| Pre-Condition | Petugas sudah login ke panel operasional perpustakaan. |
| Alur Utama (*Main Flow*) | 1. Petugas membuka menu Manajemen Data Anggota.<br>2. Untuk menambah anggota baru, petugas menekan tombol Tambah Anggota dan mengisi formulir (NIM, Nama Lengkap, Program Studi, Nomor Ponsel, dan Kata Sandi awal).<br>3. Petugas menekan tombol Simpan.<br>4. Sistem memvalidasi keunikan NIM dan kelengkapan data wajib.<br>5. Sistem menyimpan data anggota baru dengan status Aktif sehingga akun dapat langsung digunakan untuk login dan peminjaman. |
| Alur Alternatif (*Alternative Flow*) | A1. NIM Sudah Terdaftar: Jika NIM yang dimasukkan sudah ada di dalam basis data, sistem menolak penyimpanan dan menampilkan peringatan duplikasi NIM.<br>A2. Ubah atau Nonaktifkan Anggota: Petugas dapat memilih data anggota yang sudah ada untuk memperbarui nomor ponsel/program studi atau mengubah status akun menjadi Non-Aktif. |
| Post-Condition | Data anggota perpustakaan tersimpan atau diperbarui secara mutakhir di dalam basis data. |

**Tabel 3.10** Skenario Use Case UC-10: Manajemen Data Koleksi Buku

| Komponen | Deskripsi |
| --- | --- |
| Kode & Nama Use Case | UC-10: Manajemen Data Koleksi Buku |
| Aktor | Petugas Perpustakaan |
| Relasi Include | `<<include>>` UC-01: Autentikasi (Login) |
| Deskripsi Singkat | Proses penambahan, pembaruan informasi maupun jumlah stok, serta penghapusan data koleksi buku perpustakaan. |
| Pre-Condition | Petugas sudah login ke panel operasional perpustakaan. |
| Alur Utama (*Main Flow*) | 1. Petugas membuka menu Manajemen Data Koleksi.<br>2. Petugas memilih aksi tambah buku baru lalu mengisi rincian bibliografi (judul, jenis koleksi, penulis, penerbit, tahun terbit, nomor panggil, nomor eksemplar, lokasi rak, dan jumlah stok).<br>3. Petugas menekan tombol Simpan.<br>4. Sistem memvalidasi kelengkapan data dan keunikan nomor eksemplar, lalu menyimpan koleksi baru ke basis data.<br>5. Data koleksi terbaru langsung tampil pada katalog pencarian mahasiswa. |
| Alur Alternatif (*Alternative Flow*) | A1. Pembaruan Data/Stok Buku: Petugas memilih koleksi yang ada untuk mengubah rincian informasi atau menyesuaikan jumlah stok fisik.<br>A2. Penghapusan Koleksi: Petugas menghapus data buku yang sudah rusak/tidak tersedia; sistem menolak penghapusan apabila koleksi tersebut masih berstatus sedang dipinjam. |
| Post-Condition | Inventaris data koleksi buku dan jumlah stok di sistem selalu mutakhir. |

**Tabel 3.11** Skenario Use Case UC-11: Pelaporan Statistik Sirkulasi Bulanan

| Komponen | Deskripsi |
| --- | --- |
| Kode & Nama Use Case | UC-11: Pelaporan Statistik Sirkulasi Bulanan |
| Aktor | Pengelola Perpustakaan |
| Relasi Include | `<<include>>` UC-01: Autentikasi (Login) |
| Deskripsi Singkat | Proses rekapitulasi dan penyajian laporan statistik peminjaman, pengembalian, dan total denda berdasarkan periode bulan dan tahun tertentu. |
| Pre-Condition | Pengelola Perpustakaan sudah berhasil login ke sistem. |
| Alur Utama (*Main Flow*) | 1. Pengelola membuka menu Laporan Statistik Sirkulasi.<br>2. Pengelola memilih parameter filter Bulan dan Tahun yang ingin ditampilkan lalu menekan tombol Tampilkan Laporan.<br>3. Sistem mengolah dan merekap seluruh data transaksi peminjaman, pengembalian, serta nominal denda pada periode tersebut.<br>4. Sistem menyajikan tabel dan ringkasan statistik sirkulasi bulanan di layar.<br>5. Pengelola menekan tombol Unduh / Cetak Laporan untuk menyimpan dokumentasi laporan. |
| Alur Alternatif (*Alternative Flow*) | A1. Tidak Ada Transaksi pada Periode Terpilih: Jika pada bulan dan tahun yang dipilih belum tercatat transaksi, sistem menampilkan ringkasan dengan nilai nol dan keterangan data kosong. |
| Post-Condition | Pengelola memperoleh laporan statistik sirkulasi bulanan yang akurat sebagai bahan evaluasi layanan perpustakaan. |

## 3.3 Activity Diagram

**Gambar 3.2** *Activity Diagram* UC-04: Reservasi Peminjaman Buku Daring

`![Activity Diagram UC-04](../assets/activity-uc04-reservasi.png)` *(sumber: `../../diagrams/uml/activity-uc04-reservasi.puml`)*

Berdasarkan Gambar 3.2, *Activity Diagram* menggambarkan alur aktivitas pengajuan reservasi buku secara daring oleh Mahasiswa pada SIM-Perpus, yang berkaitan dengan UC-04 (Reservasi Peminjaman Buku Daring) dan UC-01 (Autentikasi/Login) sebagai prasyaratnya. Diagram disusun dalam bentuk *swimlane* yang terdiri atas dua jalur pelaku, yaitu Mahasiswa dan Sistem Perpustakaan. Pembagian ini memperjelas tanggung jawab masing-masing pihak serta titik interaksi di antara keduanya. Aktivitas yang dilakukan Mahasiswa digambarkan dengan kotak berwarna biru, sedangkan aktivitas yang diproses Sistem digambarkan dengan kotak berwarna merah muda. Simpul keputusan (*decision node*) berbentuk belah ketupat, sedangkan titik awal dan titik akhir aktivitas digambarkan dengan lingkaran sesuai notasi pada keterangan diagram.

**Gambar 3.3** *Activity Diagram* UC-08: Pengembalian Buku & Perhitungan Denda

`![Activity Diagram UC-08](../assets/activity-uc08-kembali.png)` *(sumber: `../../diagrams/uml/activity-uc08-kembali.puml`)*

Berdasarkan Gambar 3.3, *Activity Diagram* memodelkan alur proses pengembalian buku pinjaman dan perhitungan denda keterlambatan yang dilakukan oleh Petugas Perpustakaan (UC-08) dengan UC-01 (Autentikasi/Login) sebagai prasyaratnya. Diagram disusun dalam bentuk *swimlane* dengan dua jalur pelaku, yaitu Petugas Perpustakaan dan Sistem Perpustakaan. Setelah petugas memasukkan NIM peminjam atau nomor eksemplar buku, sistem membandingkan tanggal kembali aktual dengan tanggal jatuh tempo. Apabila melewati jatuh tempo, sistem menghitung denda otomatis sebesar Rp1.000 per hari per eksemplar dan petugas memverifikasi pelunasan denda di meja layanan; jika tepat waktu, denda ditetapkan Rp0. Selanjutnya, saat petugas menekan tombol Proses Pengembalian, sistem mengubah status transaksi menjadi Selesai, mencatat tanggal kembali aktual, serta menambah kembali stok buku tersedia (+1).

## 3.4 Context Diagram

**Gambar 3.4** *Context Diagram* Sistem Informasi Perpustakaan

`![Context Diagram](../assets/context-diagram.png)` *(sumber: `../../diagrams/dfd/context-diagram.drawio`)*

Berdasarkan Gambar 3.4, *Context Diagram* menggambarkan aliran data antara Sistem Informasi Manajemen Perpustakaan dengan tiga entitas eksternal, yaitu Mahasiswa, Petugas Perpustakaan, dan Pengelola Perpustakaan.

Mahasiswa berinteraksi dengan sistem untuk melakukan *login*, mencari informasi koleksi buku, melakukan reservasi, melihat status peminjaman, serta mengakses riwayat peminjaman. Petugas Perpustakaan berperan dalam mengelola data anggota, koleksi buku, reservasi, peminjaman, dan pengembalian buku. Sementara itu, Pengelola Perpustakaan dapat meminta dan memperoleh laporan bulanan, tahunan, serta statistik peminjaman dan pengembalian.

Melalui diagram ini, dapat diketahui batasan sistem, pihak-pihak yang terlibat, serta aliran data yang terjadi antara pengguna dengan sistem yang dikembangkan.

## 3.5 Data Flow Diagram (DFD) Level 0

**Gambar 3.5** DFD Level 0 SIM-Perpus

`![DFD Level 0](../assets/dfd-level-0.png)` *(sumber: `../../diagrams/dfd/dfd-level-0.drawio`)*

Diagram pada Gambar 3.5 menggambarkan aliran data pada Sistem Informasi Manajemen Perpustakaan (SIM-Perpus) Universitas Teknologi Bandung yang terdiri dari delapan proses utama, tiga entitas eksternal, dan enam *data store*. Diagram ini menunjukkan hubungan antara aktivitas mahasiswa, petugas perpustakaan, dan pengelola perpustakaan dengan proses pengolahan serta penyimpanan data di dalam sistem.

**1. Proses Utama**
- **1.0 Autentikasi (Login):** Memproses data *login* mahasiswa dan melakukan validasi akun sebelum pengguna mengakses sistem.
- **2.0 Pencarian Katalog, Detail Buku & Bookmark:** Memproses pencarian koleksi buku, menampilkan informasi detail buku, serta mengelola daftar *bookmark* mahasiswa.
- **3.0 Reservasi & Peminjaman:** Mengelola permintaan reservasi, konfirmasi reservasi, dan pencatatan transaksi peminjaman buku.
- **4.0 Layanan Chat:** Mengelola pertukaran pesan antara mahasiswa dan petugas perpustakaan.
- **5.0 Pengembalian Buku & Denda:** Memproses transaksi pengembalian buku, memperbarui status stok, dan mengelola informasi denda.
- **6.0 Pengelolaan Data Anggota:** Mengelola penambahan dan perubahan data anggota perpustakaan.
- **7.0 Pengelolaan Data Koleksi:** Mengelola data koleksi buku, termasuk penambahan, perubahan, dan penghapusan data buku.
- **8.0 Pelaporan Sirkulasi Bulanan:** Mengolah data transaksi untuk menghasilkan laporan statistik peminjaman dan pengembalian berdasarkan periode yang dipilih.

**2. Entitas Eksternal**
- **Mahasiswa:** Melakukan *login*, pencarian buku, pengelolaan *bookmark*, reservasi, serta komunikasi melalui layanan *chat*.
- **Petugas Perpustakaan:** Mengelola data anggota dan koleksi buku, melakukan konfirmasi reservasi, memproses peminjaman dan pengembalian, serta melayani komunikasi dengan mahasiswa.
- **Pengelola Perpustakaan:** Memberikan filter periode laporan dan menerima laporan statistik peminjaman serta pengembalian buku.

**3. Data Store**
- **D1 – Data Anggota:** Menyimpan informasi anggota perpustakaan.
- **D2 – Data Koleksi Buku:** Menyimpan informasi koleksi dan stok buku.
- **D3 – Data Reservasi & Peminjaman:** Menyimpan informasi reservasi dan transaksi peminjaman buku.
- **D4 – Data Bookmark:** Menyimpan daftar buku yang ditandai oleh mahasiswa.
- **D5 – Data Denda:** Menyimpan informasi denda akibat keterlambatan pengembalian buku.
- **D6 – Data Pesan Chat:** Menyimpan riwayat komunikasi antara mahasiswa dan petugas perpustakaan.

## 3.6 Data Flow Diagram (DFD) Level 1

**Gambar 3.6** Diagram DFD Level 1 Sistem Informasi Manajemen Perpustakaan (SIM-Perpus)

`![DFD Level 1](../assets/dfd-level-1-p3.png)` *(sumber: `../../diagrams/dfd/dfd-level-1-p3.drawio`)*

Berdasarkan Gambar 3.6, DFD Level 1 merupakan hasil dekomposisi dari proses **3.0 Reservasi dan Peminjaman Buku** pada DFD Level 0. Proses ini diuraikan menjadi empat subproses, yaitu **3.1 Validasi Permintaan Reservasi**, **3.2 Pemeriksaan Ketersediaan dan Kelayakan Buku**, **3.3 Konfirmasi Reservasi dan Peminjaman**, serta **3.4 Pencatatan Status dan Riwayat Peminjaman**.

Proses tersebut melibatkan dua entitas eksternal, yaitu Mahasiswa dan Petugas Perpustakaan, serta menggunakan *data store* D1 Data Anggota, D2 Data Koleksi Buku, D3 Data Reservasi dan Peminjaman, dan D5 Data Denda. Setiap subproses memiliki aliran data yang saling berhubungan untuk mendukung proses reservasi hingga pencatatan transaksi peminjaman buku.

## 3.7 Kamus Data (Data Dictionary)

### Anggota

| Nama Data | Tipe Data | Panjang | Kunci (Key) | Deskripsi |
| --- | --- | --- | --- | --- |
| nim | VARCHAR | 15 | Primary Key | No Induk Mahasiswa (untuk ID Anggota & Username Login) |
| nama_lengkap | VARCHAR | 100 | | Nama Lengkap Anggota Perpustakaan |
| password | VARCHAR | 100 | | Kata Sandi yang disimpan |
| prodi | VARCHAR | 50 | | Program Studi Mahasiswa |
| no_hp | VARCHAR | 15 | | No Hp/WhatsApp Aktif Mahasiswa |
| status_anggota | ENUM | | | Status Keaktifan Akun (Aktif, Non-Aktif) |

### Koleksi Buku

| Nama Data | Tipe Data | Panjang | Kunci (Key) | Deskripsi |
| --- | --- | --- | --- | --- |
| id_buku | INT | 11 | Primary Key | Id Unik Buku |
| no_eksemplar | VARCHAR | 25 | Unique | Nomor Eksemplar unik koleksi buku |
| nomor_panggil | VARCHAR | 30 | | Nomor Panggil, klasifikasi Buku |
| judul | VARCHAR | 150 | | Judul Lengkap Koleksi |
| jenis_koleksi | ENUM | | | Kategori Koleksi (Buku Fisik, Jurnal Cetak, Referensi Skripsi) |
| penulis | VARCHAR | 100 | | Nama Pengarang/Penulis |
| penerbit | VARCHAR | 100 | | Nama Penerbit |
| tahun_terbit | YEAR | 4 | | Tahun Terbit Koleksi |
| lokasi_rak | VARCHAR | 30 | | Kode Posisi Rak Penyimpanan Fisik di Perpustakaan |
| stok | INT | 5 | | Jumlah Eksemplar Buku yang Tersedia |

### Data Reservasi & Peminjaman

| Nama Data | Tipe Data | Panjang | Kunci (Key) | Deskripsi |
| --- | --- | --- | --- | --- |
| id_transaksi | INT | 11 | Primary Key | Id Unik Transaksi Reservasi/Peminjaman |
| kode_reservasi | VARCHAR | 20 | Unique | Kode Reservasi Digital untuk Verifikasi di Meja Layanan |
| nim | VARCHAR | 15 | Foreign Key | Relasi ke nim pada Tabel Anggota |
| id_buku | INT | 11 | Foreign Key | Relasi ke id_buku pada Tabel Koleksi Buku |
| username_petugas | VARCHAR | 50 | Foreign Key | Username Petugas Memverifikasi Peminjaman/Pengembalian |
| tanggal_reservasi | TIMESTAMPTZ | | | Waktu Pengajuan Reservasi Daring |
| tanggal_pinjam | DATE | | | Tanggal Resmi Buku Dikonfirmasi dan Diambil |
| tanggal_jatuh_tempo | DATE | | | Batas Pengembalian (7 hari kalender dari Tanggal Pinjam) |
| tanggal_kembali | DATE | | | Tanggal Aktual Buku Dikembalikan |
| status_transaksi | ENUM | | | Status (Reservasi, Dipinjam, Selesai, Dibatalkan) |

### Data Bookmark

| Nama Data | Tipe Data | Panjang | Kunci (Key) | Deskripsi |
| --- | --- | --- | --- | --- |
| id_bookmark | INT | 11 | Primary Key | Id Unik Daftar Simpanan |
| nim | VARCHAR | 15 | Foreign Key | Relasi ke nim pada Tabel Anggota |
| id_buku | INT | 11 | Foreign Key | Relasi ke id_buku pada Tabel Koleksi Buku |
| tanggal_simpan | TIMESTAMPTZ | | | Waktu Saat Mahasiswa Menyimpan Buku ke Bookmark |

### Data Denda

| Nama Data | Tipe Data | Panjang | Kunci (Key) | Deskripsi |
| --- | --- | --- | --- | --- |
| id_denda | INT | 11 | Primary Key | Id Unik Catatan Denda |
| id_transaksi | INT | 11 | Foreign Key | Relasi ke id_transaksi pada Tabel Transaksi |
| jumlah_hari_telat | INT | 4 | | Total Hari Keterlambatan Melewati Tanggal Jatuh Tempo |
| nominal_denda | INT | 10 | | Total Denda Otomatis (jumlah_hari_telat x Rp1.000) |
| status_denda | ENUM | | | Status Pelunasan Denda (Belum Lunas, Lunas) |
| tanggal_bayar | DATE | | | Tanggal Verifikasi Pelunasan Denda di Meja Layanan |

### Data Pesan Chat

| Nama Data | Tipe Data | Panjang | Kunci (Key) | Deskripsi |
| --- | --- | --- | --- | --- |
| id_pesan | INT | 11 | Primary Key | Id Unik Percakapan |
| nim | VARCHAR | 15 | Foreign Key | Relasi ke nim Pengirim/Penerima pada Tabel Anggota |
| username_petugas | VARCHAR | 50 | Foreign Key | Username Petugas yang Merespons Pesan Bantuan |
| pengirim | ENUM | | | Penanda Pihak Pengirim Pesan (Mahasiswa, Petugas) |
| isi_pesan | TEXT | | | Isi Teks Pertanyaan atau Balasan Konsultasi Koleksi |
| waktu_kirim | TIMESTAMPTZ | | | Tanggal dan Jam Pesan Dikirim |
| status_baca | ENUM | | | Status Pesan (Terkirim, Dibaca) |
