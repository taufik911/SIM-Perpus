# BAB II SOFTWARE REQUIREMENTS SPECIFICATION (SRS)

## 2.1 Deskripsi Umum

Dokumen *Software Requirements Specification* (SRS) ini mendefinisikan secara lengkap spesifikasi kebutuhan fungsional, kebutuhan nonfungsional, karakteristik pengguna, batasan operasional, serta kriteria penerimaan untuk Sistem Informasi Manajemen Perpustakaan (SIM-Perpus) Universitas Teknologi Bandung. Dokumen ini menjadi acuan bersama bagi tim pengembang dan pemangku kepentingan dalam merancang antarmuka, menyusun struktur basis data, mengimplementasikan logika sistem, dan menyusun kasus uji.

Secara perspektif produk, SIM-Perpus merupakan perangkat lunak mandiri berbasis web dengan arsitektur *client-server* yang terhubung ke basis data relasional terpusat. Seluruh transaksi reservasi, peminjaman, pengembalian, dan pembaruan jumlah eksemplar buku diproses secara terpusat pada server sehingga perubahan status ketersediaan stok langsung tercermin pada seluruh sesi pengguna.

## 2.2 Identifikasi Stakeholder

Identifikasi *stakeholder* dilakukan untuk memastikan seluruh pihak yang menggunakan layanan, menjalankan proses operasional, menetapkan kebijakan, maupun membangun sistem terwakili perspektifnya selama penggalian kebutuhan. Rincian *stakeholder* SIM-Perpus disajikan pada Tabel 2.1.

**Tabel 2.1** Identifikasi Stakeholder Sistem Informasi Manajemen Perpustakaan (SIM-Perpus)

| No | Kelompok Stakeholder | Kategori Peran | Kepentingan dan Tanggung Jawab Utama |
| --- | --- | --- | --- |
| 1 | Anggota Perpustakaan (Mahasiswa UTB) | Pengguna Langsung Utama (*End User*) | Mencari katalog buku, mengecek ketersediaan stok dan lokasi rak, menyimpan *bookmark*, mengajukan reservasi daring, memantau jadwal jatuh tempo, serta berkonsultasi melalui *chat*. |
| 2 | Petugas Perpustakaan | Pengelola Proses Operasional & Penyedia Data | Mengelola data anggota dan inventaris koleksi buku, memverifikasi kode reservasi, melayani transaksi peminjaman dan pengembalian, memverifikasi denda, serta merespons *chat* mahasiswa. |
| 3 | Pengelola / Kepala Perpustakaan | Pengambil Keputusan & Pengawas Layanan | Menetapkan kebijakan masa pinjam, batas kuota pinjaman, dan tarif denda, serta memantau laporan statistik sirkulasi bulanan untuk evaluasi kinerja perpustakaan. |
| 4 | Tim Pengembang Sistem (Kelompok 4 TIF RP 25A) | Perancang, Pengembang & Pemelihara Sistem | Melakukan elisitasi kebutuhan, menyusun SRS dan model analisis sistem, membangun aplikasi web SIM-Perpus, melakukan pengujian, serta memelihara sistem. |

## 2.3 Teknik Elisitasi Kebutuhan

Untuk memperoleh gambaran kebutuhan yang akurat dan bebas dari asumsi sepihak, tim pengembang menerapkan pendekatan triangulasi dengan menggabungkan tiga teknik elisitasi kebutuhan sebagai berikut:

1. **Wawancara (*Interview*):** Dilakukan secara terarah kepada perwakilan mahasiswa, petugas meja sirkulasi, dan pengelola perpustakaan menggunakan pertanyaan terbuka yang netral. Pertanyaan inti meliputi: (a) bagaimana cara mengecek ketersediaan buku sebelum datang ke perpustakaan, (b) seberapa sering buku yang dicari ternyata sedang dipinjam pihak lain, (c) tindakan yang dilakukan ketika stok buku kosong, (d) cara memantau batas tanggal pengembalian buku, serta (e) hambatan utama dalam pencatatan sirkulasi dan pelaporan bulanan.
2. **Kuesioner (Survei Terstruktur):** Disebarkan kepada mahasiswa Universitas Teknologi Bandung untuk mengukur pola dan frekuensi kendala secara kuantitatif. Instrumen kuesioner menggunakan pertanyaan pilihan ganda dan skala penilaian guna memvalidasi tingkat kebutuhan terhadap pencarian katalog daring, fitur simpan buku (*bookmark*), pemantauan jatuh tempo, serta preferensi akses aplikasi melalui peramban ponsel pintar (*smartphone*) dan laptop.
3. **Observasi (Pengamatan Langsung):** Dilakukan dengan mengamati secara langsung alur layanan di area rak koleksi dan meja sirkulasi perpustakaan. Observasi mencatat urutan aktivitas mahasiswa saat mencari buku, interaksi verifikasi kartu anggota, proses pencatatan peminjaman dan pengembalian oleh petugas, serta titik terjadinya antrean dan pengulangan pencatatan.

Temuan dari ketiga teknik elisitasi tersebut kemudian dipetakan melalui pendekatan tiga lapis—dari masalah pengguna, kebutuhan pengguna, hingga kebutuhan sistem yang dapat diuji—sebagaimana ditunjukkan pada Tabel 2.2.

**Tabel 2.2** Pemetaan Tiga Lapis Hasil Elisitasi Kebutuhan SIM-Perpus

| Sumber / Teknik | Masalah Pengguna (*User Problem*) | Kebutuhan Pengguna (*User Need*) | Kebutuhan Sistem (*System Requirement*) |
| --- | --- | --- | --- |
| Wawancara & Kuesioner Mahasiswa | Mahasiswa datang ke perpustakaan tanpa kepastian stok tersedia dan kesulitan menemukan letak rak koleksi. | Mahasiswa perlu mengetahui ketersediaan stok dan lokasi rak buku dari jarak jauh sebelum berkunjung. | Sistem menyediakan pencarian katalog *real-time* dengan info stok tersedia, nomor panggil, dan lokasi rak (FR-02, FR-03). |
| Wawancara & Observasi Sirkulasi | Buku yang tersedia sering sudah dipinjam orang lain saat mahasiswa tiba di perpustakaan. | Mahasiswa membutuhkan fasilitas memesan buku sementara secara daring sebelum mengambilnya. | Sistem menyediakan fitur reservasi daring dengan penahanan stok (*hold*) 1×24 jam dan kode reservasi (FR-05). |
| Kuesioner Mahasiswa | Mahasiswa kerap lupa tanggal wajib kembali sehingga terkena denda keterlambatan. | Mahasiswa perlu melihat daftar buku yang sedang dipinjam beserta tanggal jatuh tempo kapan saja. | Sistem menampilkan halaman status pinjaman aktif, jatuh tempo, estimasi denda, dan riwayat pinjam (FR-06). |
| Wawancara Petugas & Pengelola | Pencatatan transaksi, perhitungan denda, dan rekap laporan bulanan memakan waktu dan rawan selisih. | Petugas dan pengelola memerlukan pencatatan sirkulasi terkomputerisasi dan laporan bulanan otomatis. | Sistem memfasilitasi konfirmasi pinjam, proses kembali + hitung denda otomatis, dan laporan bulanan (FR-07, FR-08, FR-11). |

## 2.4 Identifikasi Aktor dan Hak Akses

Berdasarkan hasil identifikasi *stakeholder*, terdapat tiga aktor eksternal yang berinteraksi langsung dengan perangkat lunak SIM-Perpus. Pembagian hak akses setiap aktor diatur melalui mekanisme *Role-Based Access Control* (RBAC) pada Tabel 2.3.

**Tabel 2.3** Identifikasi Aktor dan Matriks Hak Akses SIM-Perpus

| Aktor | Kredensial Autentikasi | Hak Akses dan Wewenang dalam Sistem |
| --- | --- | --- |
| Anggota Perpustakaan (Mahasiswa) | NIM dan Kata Sandi | Mengakses pencarian katalog dan detail buku (publik/terautentikasi); mengelola daftar *bookmark* pribadi; mengajukan dan membatalkan reservasi peminjaman; melihat status pinjaman aktif, jatuh tempo, dan riwayat transaksi; mengirim pesan melalui fitur *chat* bantuan. |
| Petugas Perpustakaan | Username Petugas dan Kata Sandi | Memverifikasi kode reservasi daring; mencatat transaksi peminjaman langsung; memproses pengembalian buku dan memverifikasi pelunasan denda; menambah, mengubah, dan menonaktifkan data anggota; mengelola data inventaris koleksi dan eksemplar buku; membalas pesan *chat* mahasiswa. |
| Pengelola Perpustakaan | Username Pengelola dan Kata Sandi | Melihat dasbor ringkasan statistik sirkulasi; menyaring dan melihat laporan rekapitulasi peminjaman, pengembalian, serta denda per bulan dan tahun; mengunduh atau mencetak laporan bulanan. |

## 2.5 Kebutuhan Fungsional (Functional Requirements)

Kebutuhan fungsional mendefinisikan layanan dan perilaku spesifik yang harus disediakan oleh SIM-Perpus. Setiap kebutuhan diberi kode identitas unik FR-01 hingga FR-12 agar konsisten dan mudah ditelusuri ke artefak pemodelan serta pengujian pada Tabel 2.4.

**Tabel 2.4** Tabel Kebutuhan Fungsional (*Functional Requirements*) SIM-Perpus

| ID | Fitur/Fungsi | Deskripsi Kebutuhan |
| --- | --- | --- |
| FR-01 | Autentikasi (Login) Pengguna | Sistem menyediakan fitur *login* bagi anggota perpustakaan (mahasiswa), petugas, dan pengelola menggunakan ID (NIM/NIP) serta kata sandi terdaftar untuk masuk ke dalam sistem sesuai hak akses masing-masing. |
| FR-02 | Detail Informasi Buku | Sistem menampilkan halaman detail koleksi yang memuat informasi lengkap meliputi judul, penulis, penerbit, tahun terbit, nomor panggil/lokasi rak, serta jumlah ketersediaan stok buku secara aktual. |
| FR-03 | Pencarian Katalog Buku | Sistem menyediakan kolom pencarian koleksi berdasarkan kata kunci (judul, penulis, atau kategori) serta menampilkan daftar buku beserta status ketersediaan stok secara *real-time*. |
| FR-04 | Simpan Buku (Bookmark) | Sistem menyediakan fitur bagi anggota untuk menyimpan koleksi buku pilihan ke dalam daftar simpanan pribadi (*bookmark*), melihat kembali daftar tersebut, maupun menghapusnya. |
| FR-05 | Reservasi Peminjaman Buku Daring | Sistem memungkinkan anggota mengajukan reservasi peminjaman buku secara daring ketika stok tersedia, mengurangi stok sementara, serta menerbitkan bukti atau kode reservasi sebelum buku diambil di perpustakaan. |
| FR-06 | Riwayat & Status Peminjaman Buku | Sistem menampilkan daftar buku yang sedang aktif dipinjam beserta batas tanggal pengembalian (jatuh tempo), serta menampilkan riwayat seluruh buku yang pernah dipinjam oleh anggota. |
| FR-07 | Konfirmasi Peminjaman Buku | Sistem memfasilitasi petugas untuk memeriksa daftar pengajuan reservasi dari anggota, memverifikasi data peminjam dan kode buku, serta mengubah status transaksi menjadi dipinjam/aktif. |
| FR-08 | Pengembalian Buku & Perhitungan Denda | Sistem dapat memproses transaksi pengembalian buku oleh petugas berdasarkan NIM peminjam atau kode buku, menghitung denda otomatis jika melewati tanggal jatuh tempo, mengubah status menjadi selesai, serta memperbarui stok buku kembali tersedia. |
| FR-09 | Manajemen Data Anggota | Sistem menyediakan fitur bagi petugas untuk mendaftarkan dan mengelola data anggota baru yang meliputi Nama, NIM, Program Studi, dan Nomor Ponsel dengan validasi keunikan NIM agar akun aktif digunakan. |
| FR-10 | Manajemen Data Koleksi Buku | Sistem menyediakan fitur bagi petugas untuk menambahkan data buku baru (judul, penulis, penerbit, tahun terbit, kode buku, dan jumlah stok), memperbarui informasi/stok, serta menghapus data buku yang sudah tidak tersedia. |
| FR-11 | Pelaporan Statistik Sirkulasi Bulanan | Sistem dapat merekap dan menyajikan laporan statistik transaksi peminjaman dan pengembalian buku berdasarkan filter bulan dan tahun bagi pengelola perpustakaan, serta menyediakan opsi unduh atau cetak laporan. |
| FR-12 | Layanan Pesan Bantuan (Chat) | Sistem menyediakan layanan pesan langsung (*chat*) dua arah antara anggota dan petugas perpustakaan untuk menanyakan informasi koleksi maupun konsultasi layanan perpustakaan. |

## 2.6 Kebutuhan Nonfungsional (Nonfunctional Requirements)

Kebutuhan nonfungsional menetapkan atribut kualitas, batasan kinerja, keamanan, serta kondisi operasional yang harus dipenuhi oleh SIM-Perpus. Setiap kebutuhan dirumuskan secara terukur beserta mekanisme verifikasinya pada Tabel 2.5.

**Tabel 2.5** Tabel Kebutuhan Nonfungsional (*Nonfunctional Requirements*) SIM-Perpus

| ID | Kategori | Deskripsi Kebutuhan | Mekanisme Verifikasi |
| --- | --- | --- | --- |
| NF-01 | Keamanan (*Security*) | Sistem membatasi hak akses fitur berdasarkan peran pengguna (*Role-Based Access Control*), di mana hanya Petugas Perpustakaan yang dapat mengelola data koleksi, anggota, serta memverifikasi sirkulasi, dan kata sandi pengguna disimpan dalam bentuk terenkripsi (*hashing*). | Pengujian akses URL langsung antarperan pengguna dan inspeksi kolom kata sandi pada tabel pengguna di basis data. |
| NF-02 | Kinerja (*Performance*) | Sistem harus mampu merespons pencarian katalog buku dan pemuatan halaman dalam waktu kurang dari 2 detik saat diakses secara bersamaan oleh hingga 100 pengguna pada periode sibuk. | Pengujian beban (*load testing*) dan pengukuran waktu respons (*response time*) pada fitur pencarian katalog dengan 100 sesi bersamaan. |
| NF-03 | Kebolehgunaan (*Usability*) | Antarmuka aplikasi (*user interface*) didesain intuitif dan ramah pengguna (*user-friendly*), sehingga mahasiswa maupun petugas perpustakaan dapat mengoperasikan sistem dengan mudah tanpa memerlukan pelatihan khusus yang rumit. | Uji coba penggunaan (*usability testing*) menggunakan skenario tugas utama kepada perwakilan mahasiswa dan petugas. |
| NF-04 | Ketersediaan (*Availability*) | Sistem perpustakaan berbasis web harus beroperasi secara daring (*online*) mendukung layanan hingga jadwal *shift* malam dengan tingkat ketersediaan minimal 99,5% (*uptime*) setiap bulannya. | Pemantauan log waktu aktif server (*uptime monitoring*) selama periode uji operasional sistem. |
| NF-05 | Kompatibilitas & Portabilitas (*Compatibility & Portability*) | Aplikasi memiliki tampilan responsif (*responsive design*) sehingga dapat diakses dengan lancar menggunakan berbagai perangkat (ponsel pintar maupun laptop) dan kompatibel dengan peramban web modern seperti Google Chrome, Mozilla Firefox, dan Safari. | Pengujian tampilan antarmuka pada berbagai ukuran layar (*desktop* dan *mobile*) serta lintas peramban web. |

## 2.7 User Story

*User Story* merumuskan kebutuhan dari sudut pandang peran pengguna beserta nilai manfaat yang diharapkan. Daftar *User Story* US-01 hingga US-12 disusun selaras dengan kebutuhan fungsional FR-01 hingga FR-12 pada Tabel 2.6.

**Tabel 2.6** Daftar User Story Sistem Informasi Manajemen Perpustakaan (SIM-Perpus)

| ID | User Story | ID Kebutuhan |
| --- | --- | --- |
| US-01 | Sebagai anggota perpustakaan/mahasiswa, saya ingin melakukan *login* ke dalam sistem menggunakan NIM dan kata sandi agar dapat mengakses layanan perpustakaan sesuai hak akses akun saya. | FR-01 |
| US-02 | Sebagai anggota perpustakaan/mahasiswa, saya ingin melihat detail buku (judul, penulis, penerbit, tahun terbit, dan stok buku) agar dapat memastikan kesesuaian koleksi sebelum meminjamnya. | FR-02 |
| US-03 | Sebagai anggota perpustakaan/mahasiswa, saya ingin mencari daftar buku yang tersedia di perpustakaan berdasarkan kata kunci agar dapat menemukan koleksi yang dibutuhkan dengan cepat. | FR-03 |
| US-04 | Sebagai anggota perpustakaan/mahasiswa, saya ingin menyimpan buku ke dalam daftar simpanan (*bookmark*) agar dapat menandai koleksi pilihan untuk dipinjam di lain waktu. | FR-04 |
| US-05 | Sebagai anggota perpustakaan/mahasiswa, saya ingin melakukan reservasi buku secara daring agar buku yang saya butuhkan sudah diamankan sebelum diambil langsung di perpustakaan. | FR-05 |
| US-06 | Sebagai anggota perpustakaan/mahasiswa, saya ingin melihat daftar pinjaman aktif dan riwayat peminjaman buku agar dapat memantau status serta batas waktu pengembalian. | FR-06 |
| US-07 | Sebagai petugas perpustakaan, saya ingin mengonfirmasi daftar pengajuan reservasi dan peminjaman buku agar transaksi peminjaman tercatat sah dan aktif di dalam sistem. | FR-07 |
| US-08 | Sebagai petugas perpustakaan, saya ingin memproses pengembalian buku dari peminjam agar status peminjaman selesai, denda terhitung otomatis, dan stok buku kembali tersedia. | FR-08 |
| US-09 | Sebagai petugas perpustakaan, saya ingin mendaftarkan mahasiswa baru ke dalam sistem perpustakaan agar data keanggotaan terintegrasi dan dapat digunakan untuk *login* maupun meminjam buku. | FR-09 |
| US-10 | Sebagai petugas perpustakaan, saya ingin menambahkan dan mengelola data koleksi buku yang ada di perpustakaan agar katalog dan jumlah stok selalu mutakhir. | FR-10 |
| US-11 | Sebagai pengelola perpustakaan, saya ingin melihat laporan statistik peminjaman dan pengembalian buku setiap bulan agar dapat memantau aktivitas serta volume layanan perpustakaan. | FR-11 |
| US-12 | Sebagai anggota perpustakaan/mahasiswa maupun petugas, saya ingin mengirim dan membalas pesan melalui fitur *chat* bantuan agar kendala atau pertanyaan terkait koleksi dapat terselesaikan dengan cepat. | FR-12 |

## 2.8 Acceptance Criteria

*Acceptance Criteria* menetapkan batasan kondisi objektif yang wajib dipenuhi agar setiap *User Story* dinyatakan berhasil diimplementasikan. Kriteria penerimaan untuk seluruh *User Story* (US-01 hingga US-12) dijabarkan pada Tabel 2.7, sedangkan penjabaran skenario uji perilaku dalam format *Given-When-Then* untuk proses-proses utama disajikan pada Tabel 2.8.

**Tabel 2.7** Kriteria Penerimaan (*Acceptance Criteria*) per User Story

| ID | User Story | Acceptance Criteria (Kriteria Penerimaan) |
| --- | --- | --- |
| US-01 | Sebagai anggota perpustakaan/mahasiswa, saya ingin melakukan *login* ke dalam sistem agar dapat mengakses layanan perpustakaan sesuai hak akses akun saya. | • Mahasiswa dapat masuk ke sistem menggunakan NIM dan kata sandi yang terdaftar.<br>• Sistem menolak akses dan menampilkan pesan kesalahan jika NIM atau kata sandi salah.<br>• Mahasiswa yang berhasil *login* langsung diarahkan ke halaman utama (*dashboard*) sistem. |
| US-02 | Sebagai anggota perpustakaan/mahasiswa, saya ingin melihat detail buku (judul, penulis, penerbit, tahun terbit, dan stok buku) agar dapat memastikan kesesuaian koleksi sebelum meminjamnya. | • Halaman detail menampilkan informasi lengkap meliputi judul, penulis, penerbit, tahun terbit, dan jumlah stok buku.<br>• Informasi jumlah stok buku yang tampil sesuai dengan ketersediaan aktual di perpustakaan. |
| US-03 | Sebagai anggota perpustakaan/mahasiswa, saya ingin mencari daftar buku yang tersedia di perpustakaan berdasarkan kata kunci agar dapat menemukan koleksi yang dibutuhkan dengan cepat. | • Sistem menyediakan kolom pencarian untuk mencari buku berdasarkan kata kunci yang dimasukkan.<br>• Hasil pencarian menampilkan daftar buku beserta status ketersediaannya secara cepat dan akurat. |
| US-04 | Sebagai anggota perpustakaan/mahasiswa, saya ingin menyimpan buku ke dalam daftar simpanan (*bookmark*) agar dapat menandai koleksi pilihan untuk dipinjam di kemudian hari. | • Terdapat tombol simpan (*bookmark*) pada setiap koleksi buku.<br>• Buku yang disimpan langsung masuk ke halaman daftar simpanan (*bookmark*) milik mahasiswa.<br>• Mahasiswa dapat melihat kembali maupun menghapus buku dari daftar simpanan tersebut. |
| US-05 | Sebagai anggota perpustakaan/mahasiswa, saya ingin melakukan reservasi buku secara daring agar buku yang dibutuhkan sudah diamankan sebelum diambil langsung di perpustakaan. | • Tombol reservasi hanya aktif jika stok buku tersedia.<br>• Mahasiswa tidak dapat melakukan reservasi jika memiliki denda aktif atau melebihi batas maksimal peminjaman.<br>• Sistem mencatat reservasi, mengurangi stok sementara, dan memberikan bukti atau kode reservasi daring. |
| US-06 | Sebagai anggota perpustakaan/mahasiswa, saya ingin melihat riwayat dan status peminjaman buku agar dapat memantau buku yang sedang dipinjam maupun batas waktu pengembaliannya. | • Sistem menampilkan daftar seluruh buku yang pernah dan sedang dipinjam oleh mahasiswa.<br>• Setiap riwayat memuat informasi judul buku, tanggal peminjaman, tanggal pengembalian, dan status peminjaman. |
| US-07 | Sebagai petugas perpustakaan, saya ingin mengonfirmasi daftar pengajuan peminjaman buku agar transaksi peminjaman tercatat sah dan aktif di dalam sistem. | • Petugas dapat melihat daftar pengajuan reservasi/peminjaman buku yang masuk dari mahasiswa.<br>• Petugas dapat memverifikasi data peminjam dan mengonfirmasi peminjaman.<br>• Status peminjaman otomatis berubah menjadi "Dipinjam/Aktif" setelah dikonfirmasi petugas. |
| US-08 | Sebagai petugas perpustakaan, saya ingin memproses pengembalian buku dari peminjam agar status transaksi selesai dan stok buku kembali tersedia. | • Petugas dapat mencari transaksi peminjaman aktif berdasarkan NIM peminjam atau kode buku.<br>• Sistem otomatis menghitung denda jika pengembalian melewati tanggal jatuh tempo.<br>• Setelah pengembalian diproses, status peminjaman berubah menjadi "Selesai" dan stok buku otomatis bertambah kembali. |
| US-09 | Sebagai petugas perpustakaan, saya ingin mendaftarkan mahasiswa baru ke dalam sistem perpustakaan agar data keanggotaan terintegrasi dan siap digunakan untuk layanan sirkulasi. | • Tersedia formulir pendaftaran anggota baru yang memuat data wajib (Nama, NIM, Program Studi, dan Nomor Ponsel).<br>• Sistem menolak pendaftaran jika NIM sudah pernah terdaftar sebelumnya.<br>• Data mahasiswa baru yang disimpan langsung aktif dan dapat digunakan untuk *login* maupun meminjam buku. |
| US-10 | Sebagai petugas perpustakaan, saya ingin menambahkan dan mengelola data koleksi buku yang ada di perpustakaan agar katalog dan jumlah stok selalu mutakhir. | • Petugas dapat menambahkan data buku baru (judul, penulis, penerbit, tahun terbit, kode buku, dan jumlah stok).<br>• Petugas dapat mengubah atau memperbarui informasi serta jumlah stok buku yang sudah ada.<br>• Petugas dapat menghapus data buku yang sudah tidak tersedia/rusak, dan perubahan langsung tampil di katalog. |
| US-11 | Sebagai pengelola perpustakaan, saya ingin melihat laporan statistik peminjaman dan pengembalian buku setiap bulan agar dapat memantau aktivitas perpustakaan. | • Sistem menyajikan data rekapitulasi jumlah peminjaman dan pengembalian buku per bulan.<br>• Pengelola dapat memilih filter bulan dan tahun tertentu untuk melihat laporan aktivitas.<br>• Laporan statistik dapat ditampilkan dengan jelas dan diunduh atau dicetak sebagai dokumentasi. |
| US-12 | Sebagai anggota perpustakaan/mahasiswa maupun petugas, saya ingin menggunakan layanan *chat* bantuan agar pertanyaan terkait informasi koleksi dapat terjawab dengan cepat. | • Mahasiswa dapat mengirim pesan bantuan kepada petugas melalui menu *chat* di dalam aplikasi.<br>• Petugas dapat melihat pesan masuk dari mahasiswa dan mengirimkan balasan secara langsung.<br>• Riwayat percakapan tersimpan dan tampil secara kronologis pada kedua sisi pengguna. |

**Tabel 2.8** Skenario Pengujian Perilaku (Format *Given-When-Then*) pada Alur Utama Sistem

| ID US | Skenario Pengujian | Given (Kondisi Awal) | When (Tindakan/Pemicu) | Then (Hasil yang Diharapkan) |
| --- | --- | --- | --- | --- |
| US-01 | Login Berhasil (TC-01) | Pengguna berada di halaman login dan memiliki akun terdaftar. | Pengguna memasukkan ID (NIM/NIP) dan kata sandi yang valid lalu menekan tombol "Login". | Sistem memvalidasi akun dan mengarahkan pengguna masuk ke halaman utama (*dashboard*) sesuai perannya. |
| US-01 | Login Gagal (TC-02) | Pengguna berada di halaman login sistem. | Pengguna memasukkan ID atau kata sandi yang salah lalu menekan tombol "Login". | Sistem menolak akses masuk dan menampilkan pesan peringatan kesalahan login. |
| US-02 | Melihat Detail Buku (TC-03) | Mahasiswa berada pada halaman daftar koleksi buku perpustakaan. | Mahasiswa memilih dan menekan salah satu judul buku. | Sistem menampilkan halaman detail buku yang berisi judul, penulis, penerbit, tahun terbit, nomor panggil, lokasi rak, dan jumlah stok buku. |
| US-03 | Mencari Daftar Buku (TC-04) | Mahasiswa berada di halaman katalog pencarian buku. | Mahasiswa mengetikkan kata kunci judul atau penulis pada kolom pencarian lalu menekan tombol "Cari". | Sistem menampilkan daftar buku yang sesuai kata kunci beserta informasi ketersediaan stoknya. |
| US-04 | Menyimpan Buku ke Bookmark (TC-05) | Mahasiswa sedang membuka halaman detail informasi sebuah buku. | Mahasiswa menekan tombol "Simpan / Bookmark". | Buku berhasil ditambahkan ke dalam daftar simpanan (*bookmark*) milik mahasiswa. |
| US-05 | Reservasi Buku Daring Berhasil (TC-06) | Mahasiswa sudah login, tidak memiliki denda aktif, dan stok buku yang dipilih tersedia. | Mahasiswa menekan tombol "Reservasi" pada buku yang dipilih. | Sistem mencatat reservasi daring, mengurangi stok tersedia sementara, dan menampilkan bukti/kode reservasi. |
| US-05 | Reservasi Buku Ditolak (TC-07) | Mahasiswa sudah login, tetapi stok buku yang dipilih sedang kosong. | Mahasiswa mencoba menekan tombol "Reservasi" pada buku tersebut. | Sistem menolak proses reservasi dan menampilkan informasi bahwa stok buku sedang habis. |
| US-06 | Melihat Riwayat Peminjaman (TC-08) | Mahasiswa sudah login ke dalam akunnya. | Mahasiswa membuka menu "Riwayat Peminjaman". | Sistem menampilkan daftar buku yang pernah dan sedang dipinjam beserta tanggal pinjam, jatuh tempo, dan statusnya. |
| US-07 | Konfirmasi Daftar Peminjaman (TC-09) | Petugas berada di halaman daftar pengajuan peminjaman/reservasi. | Petugas memverifikasi data peminjam dan menekan tombol "Konfirmasi" pada pengajuan mahasiswa. | Status peminjaman berubah menjadi aktif dan buku resmi tercatat sedang dipinjam oleh mahasiswa. |
| US-08 | Memproses Pengembalian Buku (TC-10) | Petugas membuka menu pengembalian buku dan menerima buku dari peminjam. | Petugas memasukkan NIM peminjam atau kode buku lalu menekan tombol "Proses Pengembalian". | Status peminjaman berubah menjadi selesai, denda terhitung otomatis jika melewati jatuh tempo, dan stok buku bertambah kembali. |
| US-09 | Pendaftaran Mahasiswa Baru Berhasil (TC-11) | Petugas membuka formulir pendaftaran anggota baru dan NIM belum terdaftar. | Petugas mengisi data lengkap mahasiswa baru (Nama, NIM, Program Studi, dan Nomor Ponsel) lalu menekan tombol "Simpan". | Data mahasiswa baru tersimpan ke dalam sistem dan akun langsung aktif digunakan. |
| US-09 | Pendaftaran Mahasiswa Ditolak (NIM Duplikat) (TC-12) | Petugas membuka formulir pendaftaran anggota baru dan NIM sudah terdaftar di sistem. | Petugas mengisi formulir dengan NIM yang sudah ada lalu menekan tombol "Simpan". | Sistem menolak penyimpanan data dan menampilkan pesan peringatan bahwa NIM sudah terdaftar. |
| US-10 | Menambahkan dan Mengelola Data Buku (TC-13) | Petugas berada di halaman manajemen data koleksi buku. | Petugas menambahkan data buku baru atau memperbarui stok/detail buku lama lalu menekan tombol "Simpan". | Data buku baru maupun perubahan data berhasil tersimpan dan langsung diperbarui di katalog sistem. |
| US-11 | Melihat Laporan Statistik Bulanan (TC-14) | Pengelola perpustakaan berada di halaman laporan statistik. | Pengelola memilih filter bulan dan tahun tertentu lalu menampilkan laporan. | Sistem menampilkan data statistik jumlah peminjaman, pengembalian, dan denda pada bulan yang dipilih. |
| US-12 | Mengirim dan Membalas Pesan Chat Bantuan (TC-15) | Mahasiswa dan petugas sudah login pada akun masing-masing. | Mahasiswa mengirim pesan pertanyaan melalui menu *chat* dan petugas membalas pesan tersebut. | Pesan terkirim dan ditampilkan secara berurutan pada ruang percakapan kedua pengguna. |

## 2.9 Prioritas Kebutuhan

Penetapan prioritas dilakukan untuk memandu urutan pengerjaan per *increment* berdasarkan tingkat urgensi operasional dan nilai manfaat bagi pengguna. Klasifikasi menggunakan tiga tingkat prioritas: *High Priority* (wajib pada rilis inti), *Medium Priority* (penting sebagai penyempurnaan operasional), dan *Low Priority* (fitur pelengkap bila waktu mencukupi), sebagaimana disajikan pada Tabel 2.9.

**Tabel 2.9** Matriks Prioritas Kebutuhan Fungsional SIM-Perpus

| ID US | Ringkasan Kebutuhan | High Priority (Inti) | Medium Priority | Low Priority |
| --- | --- | --- | --- | --- |
| US-01 | Autentikasi Pengguna | Login menggunakan NIM/NIP & kata sandi terenkripsi serta pengaturan hak akses (RBAC). | Fitur "Ingat Saya" (*Remember Me*) dan tampilkan/sembunyikan kata sandi. | Log riwayat waktu login terakhir pengguna. |
| US-02 | Detail Informasi & Lokasi Rak | Informasi bibliografi lengkap (judul, penulis, penerbit, tahun terbit), nomor panggil, lokasi rak, dan jumlah stok aktual. | Tampilan abstrak atau sinopsis ringkas buku. | Ulasan atau penilaian (*rating*) buku dari peminjam. |
| US-03 | Pencarian Katalog & Cek Stok | Pencarian koleksi berdasarkan kata kunci judul, pengarang, atau kategori beserta status stok *real-time*. | Filter pencarian berdasarkan jenis koleksi dan tahun terbit. | Saran kata kunci pencarian otomatis (*autocomplete*). |
| US-04 | Simpan Buku (Bookmark) | Tombol simpan (*bookmark*) pada buku dan halaman daftar simpanan pribadi mahasiswa. | Pengelompokan atau pemberian catatan singkat pada daftar *bookmark*. | Ekspor daftar *bookmark* ke format PDF. |
| US-05 | Reservasi Peminjaman Daring | Validasi kelayakan akun/bebas denda, penahanan (*hold*) stok sementara selama 24 jam, dan penerbitan kode reservasi. | Pembatalan reservasi secara mandiri oleh mahasiswa sebelum dikonfirmasi petugas. | Notifikasi pengingat batas waktu pengambilan buku. |
| US-06 | Status & Riwayat Peminjaman | Daftar buku yang sedang aktif dipinjam, tanggal jatuh tempo, dan arsip riwayat peminjaman selesai. | Penanda warna peringatan saat mendekati tanggal jatuh tempo pengembalian. | Unduh bukti riwayat bebas pustaka. |
| US-07 | Konfirmasi Peminjaman Buku | Verifikasi kode reservasi mahasiswa dan pencatatan transaksi peminjaman langsung oleh petugas. | Cetak bukti struk transaksi peminjaman. | Pemindaian *barcode* kartu tanda mahasiswa (KTM). |
| US-08 | Pengembalian Buku & Denda | Proses pengembalian buku berdasarkan NIM/kode buku, perhitungan denda otomatis, dan pembaruan (*update*) stok kembali tersedia. | Rincian riwayat pembayaran denda per transaksi. | Peringatan daftar keterlambatan aktif pada dasbor petugas. |
| US-09 | Manajemen Data Anggota | Tambah, ubah, dan nonaktifkan data anggota (Nama, NIM, Program Studi, Nomor Ponsel) dengan validasi NIM unik. | Pencarian dan filter data anggota berdasarkan program studi. | Reset kata sandi akun mahasiswa oleh petugas. |
| US-10 | Manajemen Data Koleksi Buku | Pengelolaan data buku (CRUD), lokasi rak, kode eksemplar, dan jumlah stok buku. | Filter data koleksi berdasarkan lokasi rak atau kategori. | Impor data koleksi buku secara massal melalui berkas CSV. |
| US-11 | Laporan Statistik Bulanan | Rekapitulasi tabel transaksi peminjaman, pengembalian, dan denda bulanan bagi pengelola perpustakaan. | Grafik visual tren sirkulasi bulanan dan ekspor laporan ke PDF/Excel. | Perbandingan statistik sirkulasi antarbulan atau antartahun. |
| US-12 | Layanan Pesan Bantuan (Chat) | Percakapan teks dua arah antara mahasiswa dan petugas perpustakaan. | Indikator pesan belum dibaca (*unread badge*). | Template jawaban cepat bagi petugas. |

## 2.10 Requirements Traceability Matrix (RTM)

*Requirements Traceability Matrix* (RTM) memetakan keterhubungan dua arah antara kebutuhan fungsional (FR), *User Story* (US), *Use Case* (UC), model proses pada DFD/*Activity Diagram*, hingga kasus uji (*Test Case* / TC) sebagaimana ditunjukkan pada Tabel 2.10.

**Tabel 2.10** Requirements Traceability Matrix (RTM) SIM-Perpus

| ID FR | ID US | Nama Kebutuhan | ID Use Case | Model Proses & Aktivitas | ID Test Case |
| --- | --- | --- | --- | --- | --- |
| FR-01 | US-01 | Autentikasi dan Manajemen Sesi | UC-01 | DFD Level 0 (Proses 1.0); Activity Diagram UC-04 | TC-01, TC-02 |
| FR-02 | US-02 | Detail Informasi & Lokasi Rak Buku | UC-02 | DFD Level 0 (Proses 2.0) | TC-03 |
| FR-03 | US-03 | Pencarian Katalog & Cek Stok Real-Time | UC-02 | DFD Level 0 (Proses 2.0) | TC-04 |
| FR-04 | US-04 | Simpan Buku (Bookmark) | UC-03 | DFD Level 0 (Proses 2.0) | TC-05 |
| FR-05 | US-05 | Reservasi Peminjaman Buku Daring | UC-04 | DFD Level 0 (Proses 3.0); DFD Level 1 (Proses 3.1, 3.2); Activity Diagram UC-04 | TC-06, TC-07 |
| FR-06 | US-06 | Pemantauan Status & Riwayat Pinjam | UC-05 | DFD Level 0 (Proses 3.0); DFD Level 1 (Proses 3.4) | TC-08 |
| FR-07 | US-07 | Konfirmasi Reservasi & Peminjaman Buku | UC-07 | DFD Level 0 (Proses 3.0); DFD Level 1 (Proses 3.3) | TC-09 |
| FR-08 | US-08 | Pengembalian Buku & Perhitungan Denda | UC-08 | DFD Level 0 (Proses 5.0); Activity Diagram UC-08 | TC-10 |
| FR-09 | US-09 | Manajemen Data Anggota | UC-09 | DFD Level 0 (Proses 6.0) | TC-11, TC-12 |
| FR-10 | US-10 | Manajemen Data Koleksi Buku | UC-10 | DFD Level 0 (Proses 7.0) | TC-13 |
| FR-11 | US-11 | Pelaporan Statistik Sirkulasi Bulanan | UC-11 | DFD Level 0 (Proses 8.0) | TC-14 |
| FR-12 | US-12 | Layanan Pesan Bantuan (Chat) | UC-06 | DFD Level 0 (Proses 4.0) | TC-15 |
