   ## Milestone v1.1 — API/Data Extension

- **Nama Aplikasi:** KampusKita
- **Nama & NIM:** Naufai Daulah Imana — 2410651051
- **Milestone:** API/Data Extension v1.1
- **Sumber Data:** REST API Publik
- **URL Endpoint:** `https://jsonplaceholder.typicode.com/todos`
- **Struktur JSON Singkat:**
  Setiap elemen JSON berbentuk objek dengan field `userId` (int), `id` (int), `title` (String), dan `completed` (bool), yang dipetakan ke `TaskItem` (mengambil maksimal 10 data teratas).
- **Cara Menjalankan Aplikasi:**
  1. Pastikan `http: ^1.2.0` sudah ada di `pubspec.yaml`.
  2. Jalankan `flutter pub get` di terminal.
  3. Jalankan `flutter run -d chrome`.
- **Bukti Tampilan:**
  - Screenshot / video data tampil: https://drive.google.com/drive/folders/13yBOUc2c_uWbxOV7P6eMTLuqTecXB4Js?usp=drive_link
- **Catatan Loading, Error, dan Empty State:**
  - **Loading state:** Menampilkan `CircularProgressIndicator` dan teks `"Memuat data dari API..."` saat `ConnectionState.waiting`.
  - **Error state:** Menampilkan pesan kegagalan memuat data serta tombol **Coba Lagi** (`snapshot.hasError`).
  - **Empty state:** Menampilkan pesan `"Belum ada data tersedia."` jika list data kosong, serta tampilan tidak ditemukan dengan tombol **Reset Pencarian** jika hasil filter pencarian kosong.
- **Kendala dan Solusi:**
  - Menambahkan dan menjalankan `flutter pub get` untuk `package:http`, memperbaiki test bawaan agar mengarah ke `KampusKitaApp`, serta memastikan perintah dijalankan di terminal proyek (`kampuskita_v1`).
- **Catatan AI:**
  - Digunakan untuk membantu penjelasan konsep/error, kerangka kode (`TaskItem`, `TaskApiService`, `ApiTaskPage`), dan draf dokumentasi. Lihat rincian di `AI_USAGE.md`.
- **Rencana Pengembangan Menuju BAB 9:**
  - Menyiapkan alur login/autentikasi dasar, validasi keamanan input, dan perlindungan privasi data pengguna.