---
trigger: model_decision
description: "Aktifkan saat membuat, mengubah, atau mengaudit diagram UML (PlantUML) atau DFD/Context Diagram di folder diagrams/."
---

# Aturan Pemodelan Diagram

1. **Pemisahan Notasi**
   - Folder `diagrams/uml/` khusus **OMG UML 2.5.1** dalam format **PlantUML (`.puml`)**: Use Case Diagram, Activity Diagram (*swimlane*), dan ERD.
   - Folder `diagrams/dfd/` khusus **Context Diagram & DFD** (bukan notasi UML) dalam format `.drawio`.

2. **Proses & Data Store Baku DFD Level 0**
   - Proses: `1.0` Autentikasi (Login), `2.0` Pencarian Katalog/Detail/Bookmark, `3.0` Reservasi & Peminjaman, `4.0` Layanan Chat, `5.0` Pengembalian Buku & Denda, `6.0` Pengelolaan Data Anggota, `7.0` Pengelolaan Data Koleksi, `8.0` Pelaporan Sirkulasi Bulanan.
   - Data Store: `D1` Data Anggota, `D2` Data Koleksi Buku, `D3` Data Reservasi & Peminjaman, `D4` Data Bookmark, `D5` Data Denda, `D6` Data Pesan Chat.

3. **Konsistensi & Balancing**
   - Pastikan entitas eksternal dan aliran data pada batas sistem konsisten antara Context Diagram, DFD Level 0, dan DFD Level 1 (dekomposisi Proses 3.0 → 3.1–3.4).
   - Setiap diagram baru yang diekspor ke gambar simpan di `laporan/assets/` dan daftarkan di Daftar Gambar (`laporan/docs/00-sampul-dan-daftar.md`).
