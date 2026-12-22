# BAB I PENDAHULUAN

## 1.1 Latar Belakang

Perpustakaan perguruan tinggi memegang peran penting dalam menyediakan sumber referensi dan bahan ajar bagi mahasiswa. Seiring meningkatnya kebutuhan akses informasi di lingkungan kampus, kualitas layanan perpustakaan tidak hanya bergantung pada kelengkapan koleksi, tetapi juga pada kemudahan akses informasi dan efisiensi layanan sirkulasi.

Berdasarkan hasil wawancara, observasi alur layanan, dan kuesioner terhadap pengguna perpustakaan kampus, masih ditemukan sejumlah kendala dalam proses layanan saat ini. Mahasiswa kerap datang langsung ke perpustakaan tanpa kepastian apakah buku yang dicari tersedia di rak atau sedang dipinjam, sehingga kunjungan sering kali menjadi kurang efisien. Anggota juga belum memiliki sarana mandiri untuk memantau daftar buku yang sedang aktif dipinjam, batas tanggal jatuh tempo, maupun riwayat peminjaman terdahulu. Selain itu, mahasiswa belum memiliki fasilitas untuk mengamankan (mereservasi) buku yang masih tersedia secara daring sebelum mengambilnya ke perpustakaan, sehingga buku kerap lebih dulu dipinjam pengunjung lain di tempat. Di sisi operasional, meskipun *Senayan Library Management System* (SLiMS) telah dimanfaatkan untuk pengelolaan internal, proses pendaftaran anggota baru, pengecekan status pinjaman, layanan tanya jawab informasi koleksi, serta rekapitulasi laporan bulanan masih memicu kepadatan antrean dan memakan waktu pengerjaan.

Untuk mengatasi permasalahan tersebut, dirancang Sistem Informasi Manajemen Perpustakaan Kampus (SIM-Perpus) berbasis aplikasi web responsif yang dapat diakses melalui ponsel pintar (*smartphone*) maupun laptop. Sistem ini mengintegrasikan pencarian katalog dan pengecekan stok secara *real-time*, pengajuan reservasi peminjaman buku daring, pemantauan pinjaman aktif dan riwayat peminjaman, layanan *chat* bantuan, hingga pengelolaan sirkulasi, keanggotaan berbasis NIM, serta pelaporan statistik bulanan bagi petugas maupun pengelola perpustakaan.

## 1.2 Identifikasi Masalah

Berdasarkan latar belakang yang telah diuraikan, permasalahan yang menjadi fokus dalam perancangan SIM-Perpus dapat diidentifikasi sebagai berikut:

1. Mahasiswa tidak dapat memeriksa ketersediaan stok dan lokasi rak buku secara *real-time* sebelum datang ke perpustakaan, sehingga berisiko melakukan kunjungan yang kurang efisien saat buku sedang dipinjam anggota lain.
2. Anggota perpustakaan belum memiliki akses mandiri yang praktis untuk memantau daftar pinjaman aktif, sisa masa peminjaman, batas tanggal pengembalian (jatuh tempo), serta riwayat peminjaman terdahulu.
3. Belum tersedia fasilitas reservasi peminjaman buku secara daring untuk mengamankan stok buku yang tersedia sementara waktu sebelum mahasiswa datang mengambilnya ke meja layanan.
4. Proses pendaftaran anggota baru, pengecekan status pinjaman, dan administrasi sirkulasi di meja layanan masih memerlukan proses langsung di tempat, sehingga menimbulkan kepadatan antrean pada jam sibuk.
5. Belum tersedianya media komunikasi daring (*chat* bantuan) antara anggota dan petugas untuk menanyakan informasi koleksi, serta lambatnya proses rekapitulasi laporan statistik sirkulasi bulanan bagi pengelola perpustakaan.

## 1.3 Rumusan Masalah

Mengacu pada latar belakang permasalahan operasional di atas, rumusan masalah dalam penyusunan analisis kebutuhan dan pemodelan perangkat lunak SIM-Perpus adalah sebagai berikut:

1. Bagaimana menganalisis kendala operasional pada proses pencarian koleksi, reservasi, serta sirkulasi peminjaman dan pengembalian buku di Perpustakaan Universitas Teknologi Bandung menjadi spesifikasi kebutuhan perangkat lunak yang jelas, terukur, dan dapat diuji?
2. Bagaimana memilih dan menerapkan model proses pengembangan perangkat lunak yang selaras dengan karakteristik proyek, tingkat risiko, serta kapasitas tim pengembang SIM-Perpus?
3. Bagaimana menerjemahkan dokumen *Software Requirements Specification* (SRS) ke dalam model analisis sistem yang mencakup *Use Case Diagram*, Skenario *Use Case*, *Activity Diagram*, *Context Diagram*, DFD Level 0, DFD Level 1, dan Kamus Data secara konsisten?
4. Bagaimana memastikan kesesuaian, keseimbangan aliran data (*balancing*), serta keterlacakan penuh (*end-to-end traceability*) antara kebutuhan pengguna, artefak pemodelan analisis, dan skenario pengujian sistem?

## 1.4 Tujuan Pengembangan Sistem

Tujuan pengembangan Sistem Informasi Manajemen Perpustakaan (SIM-Perpus) Universitas Teknologi Bandung adalah sebagai berikut:

1. Mempermudah mahasiswa dalam mencari koleksi perpustakaan (buku fisik, jurnal, dan referensi skripsi) serta mengetahui status ketersediaan stok dan lokasi rak sebelum datang ke perpustakaan.
2. Menyediakan fasilitas reservasi peminjaman buku secara daring agar mahasiswa dapat mengamankan ketersediaan buku sementara sebelum melakukan pengambilan fisik di meja layanan.
3. Memudahkan mahasiswa memantau daftar pinjaman aktif, batas waktu pengembalian (jatuh tempo), riwayat peminjaman, serta berkonsultasi dengan petugas melalui fitur pesan bantuan (*chat*).
4. Membantu petugas perpustakaan mengelola data anggota, inventaris koleksi buku, verifikasi reservasi, transaksi peminjaman, pengembalian, serta perhitungan denda keterlambatan secara terintegrasi.
5. Menyediakan rekapitulasi laporan statistik sirkulasi peminjaman, pengembalian, dan denda bulanan bagi pengelola perpustakaan untuk mendukung evaluasi layanan.

## 1.5 Batasan Masalah

Agar perancangan dan pemodelan analisis berjalan terarah sesuai ruang lingkup proyek perkuliahan, batasan sistem ditetapkan sebagai berikut:

1. SIM-Perpus dikembangkan sebagai aplikasi berbasis web dengan tampilan responsif yang dapat diakses melalui peramban *desktop* maupun perangkat seluler (*mobile*).
2. Pengguna sistem dibatasi pada tiga peran utama dengan hak akses terpisah, yaitu Anggota Perpustakaan (Mahasiswa), Petugas Perpustakaan, dan Pengelola Perpustakaan.
3. Jenis koleksi yang dikelola mencakup buku fisik, jurnal cetak, dan referensi skripsi yang memiliki nomor panggil (*call number*), lokasi rak, serta nomor eksemplar unik.
4. Reservasi peminjaman dilakukan secara daring oleh mahasiswa terhadap koleksi yang berstatus tersedia dengan batas waktu pengambilan maksimal 1 × 24 jam; apabila melewati batas tersebut, sistem membatalkan reservasi dan mengembalikan stok tersedia secara otomatis.
5. Pengambilan fisik buku yang telah direservasi maupun pengembalian buku pinjaman tetap dilakukan secara langsung di meja layanan perpustakaan dengan verifikasi petugas.
6. Setiap anggota diperbolehkan meminjam maksimal 3 eksemplar koleksi dengan masa pinjam standar 7 hari kalender, dan dikenakan denda keterlambatan sebesar Rp1.000 per hari per eksemplar.
7. Sistem tidak mencakup transaksi pembayaran denda melalui gerbang pembayaran daring (*payment gateway*) maupun layanan pengiriman buku ke alamat mahasiswa.
8. Pelaporan yang dihasilkan berfokus pada rekapitulasi statistik transaksi peminjaman, pengembalian, dan denda per periode bulan dan tahun.

## 1.6 Gambaran Umum Sistem

SIM-Perpus dirancang dengan arsitektur aplikasi web terpusat yang menghubungkan seluruh aktivitas layanan perpustakaan ke dalam satu basis data operasional. Secara fungsional, layanan sistem terbagi ke dalam tiga ruang kerja utama sesuai peran pengguna:

- **Ruang Kerja Anggota Perpustakaan (Mahasiswa):** Mahasiswa dapat menelusuri katalog koleksi berdasarkan kata kunci judul, pengarang, atau kategori tanpa harus *login* terlebih dahulu. Setelah masuk menggunakan NIM dan kata sandi, mahasiswa dapat menyimpan buku ke daftar bacaan pribadi (*bookmark*), mengajukan reservasi peminjaman daring untuk memperoleh Kode Reservasi Digital, memantau daftar pinjaman aktif beserta tanggal jatuh tempo, melihat riwayat peminjaman, serta mengirim pesan konsultasi kepada petugas.
- **Ruang Kerja Petugas Perpustakaan:** Petugas perpustakaan mengakses panel operasional untuk memverifikasi kode reservasi mahasiswa, mencatat transaksi peminjaman langsung berdasarkan NIM dan nomor eksemplar, memproses pengembalian buku sekaligus memeriksa perhitungan denda keterlambatan otomatis, mengelola data anggota baru maupun pembaruan data koleksi buku, serta membalas pesan bantuan mahasiswa.
- **Ruang Kerja Pengelola Perpustakaan:** Pengelola perpustakaan memiliki akses pemantauan manajerial berupa dasbor ringkasan sirkulasi dan modul laporan statistik bulanan yang dapat disaring berdasarkan bulan dan tahun tertentu serta diekspor sebagai bahan evaluasi kebijakan layanan.

## 1.7 Pemilihan Model Proses Pengembangan Perangkat Lunak

Pemilihan model proses perangkat lunak bertujuan menentukan alur kerja pengembangan Sistem Informasi Manajemen Perpustakaan Kampus (SIM-Perpus) agar setiap tahapan—mulai dari analisis kebutuhan, perancangan, pengodean, hingga pengujian—berjalan terarah. Sebelum menentukan pendekatan yang digunakan, dilakukan perbandingan terhadap tiga model proses perangkat lunak, yaitu *Waterfall*, *Prototype*, dan *Agile*. Tim membandingkan beberapa model proses utama sebagaimana dirangkum pada Tabel 1.1.

**Tabel 1.1** Perbandingan Model Proses Pengembangan Perangkat Lunak untuk Proyek SIM-Perpus

| Aspek Perbandingan | Model Waterfall | Model Prototype | Model Agile |
| --- | --- | --- | --- |
| Alur Pengerjaan | Linear dan berurutan satu kali jalan | Iteratif pada tahap validasi desain awal | Iteratif dan bertahap per modul (*sprint*) |
| Fleksibilitas Perubahan | Rendah (sulit diubah di tengah proses) | Tinggi pada tahap perancangan antarmuka | Tinggi di setiap siklus iterasi pengerjaan |
| Keterlibatan Pengguna | Dominan di awal dan akhir proyek | Intensif saat evaluasi purwarupa awal | Berkelanjutan pada setiap hasil rilis *sprint* |
| Kesesuaian dengan SIM-Perpus | Kurang sesuai karena butuh penyesuaian alur bertahap | Cocok sebagai pendukung validasi tampilan awal | Paling sesuai untuk skala tim dan rilis bertahap |

Berdasarkan perbandingan pada Tabel 1.1, pengembangan SIM-Perpus menerapkan **Model Agile** yang didukung pembuatan *prototype* antarmuka pada tahap awal. Pemilihan pendekatan ini didasarkan pada tiga pertimbangan utama:

1. **Penyesuaian Alur Layanan Pengguna:** Fitur utama SIM-Perpus—seperti pencarian katalog *real-time*, reservasi peminjaman daring, dan pemantauan jatuh tempo—memerlukan penyesuaian alur agar praktis digunakan oleh mahasiswa maupun petugas perpustakaan.
2. **Validasi Antarmuka Lintas Perangkat:** Karena sistem dirancang responsif untuk *smartphone* dan laptop, pembuatan *prototype* di awal iterasi membantu memastikan kenyamanan tata letak tampilan sebelum masuk ke tahap pengodean penuh.
3. **Efisiensi Kerja Tim dalam Satu Semester:** Pembagian target ke dalam beberapa *sprint* memudahkan tim membagi tanggung jawab per modul dan memastikan setiap bagian sistem dapat diuji secara bertahap.
