# Catatan Penggunaan AI (AI Usage Log)

Dokumen ini mencatat pemanfaatan kecerdasan buatan (AI) selama pengembangan **KampusKita App (v0.0)**.

## Bagian yang Dibantu AI
- Meminta Bantuan untuk membantu membuat Pembuatan draf dokumentasi teknis (`README.md` dan `CHANGELOG.md`).
- Penyesuaian kode pengujian unit pada `test/widget_test.dart`.

## Penyesuaian yang Dilakukan Secara Mandiri
- Menyesuaikan teks deskripsi, judul, dan pemilihan ikon agar relevan dengan konsep aplikasi informasi akademik mahasiswa (**KampusKita**).
- Mengatur jarak (*padding* dan `SizedBox`) serta skema warna agar proporsional saat dijalankan pada tampilan layar lebar di Google Chrome.

# Catatan Penggunaan AI (AI Usage Log)

## Versi v0.2 (Form & Validasi Input)
- **Bagian yang Dibantu AI:** Penyusunan struktur `Form` dengan `GlobalKey<FormState>`, fungsi logika `validator` pada `TextFormField`, serta penyusunan dokumentasi pembaruan `README.md` dan `CHANGELOG.md`.
- **Penyesuaian Mandiri:** Menyesuaikan aturan validasi agar sesuai dengan kebutuhan data mahasiswa (NIM minimal 8 digit angka dan validasi domain email), mengatur tampilan kartu status `setState`, serta menguji skenario input kosong maupun input valid secara langsung pada Flutter Web (Chrome).

# Catatan Penggunaan AI — Milestone v1.1 (KampusKita)

- **Nama Tool:** Gemini
- **Tanggal Penggunaan:** Desember 2026
- **Peran AI:** Explainer, Scaffolder, Reviewer
- **Tujuan Penggunaan:** Memahami integrasi REST API/JSON di Flutter, menyusun struktur model/service/halaman `FutureBuilder`, menambahkan fitur pencarian & tampilan tidak ditemukan, mengatasi kendala `flutter pub get` / test, serta menyusun draf dokumentasi v1.1.
- **Bagian yang Dibantu:** membantu check`lib/models/task_item.dart`, `lib/services/task_api_service.dart`, `lib/pages/api_task_page.dart`, dan membantu membuat integrasi tombol di `lib/home_page.dart`
- **Modifikasi yang Saya Lakukan:** Menyesuaikan integrasi ke proyek `kampuskita_v1` dan tampilan `HomePage` yang sudah ada, memeriksa hasil di VS Code dan Chrome, serta melengkapi data identitas dan bukti pengumpulan.
- **Bagian yang Saya Pahami:** Alur request HTTP GET ke endpoint JSON, parsing JSON ke model `TaskItem`, penggunaan `FutureBuilder` untuk loading/error/empty/data state, dan pembaruan dokumentasi versi.
- **Bagian yang Masih Perlu Saya Pelajari:** Penanganan skenario response JSON bersarang yang lebih kompleks dan pengujian otomatis widget/service secara lebih menyeluruh.
- **Apakah ada data sensitif yang dimasukkan?** Tidak (tidak ada API key, token, password, credential, endpoint privat, atau data sensitif yang dimasukkan).