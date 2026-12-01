### 4. Pembaruan File `CHANGELOG.md` dengan Entri `v0.2` (Poin 8)
Buka **`CHANGELOG.md`**, lalu tambahkan entri versi **`[0.2.0]`** di bagian paling atas:

```markdown
# Changelog

Semua perubahan penting pada proyek **KampusKita App** dicatat dalam berkas ini.

## [0.2.0] - 2026-11-15

### Added
- Mengimplementasikan widget `Form` dengan `GlobalKey<FormState>` dan 3 `TextFormField` (Nama Lengkap, NIM, Email) pada `lib/profile_page.dart`.
- Menambahkan validasi wajib diisi, validasi panjang minimal karakter, validasi format angka untuk NIM, serta validasi format email (`@` dan `.`).
- Menerapkan pengelolaan state lokal menggunakan `StatefulWidget` dan `setState` untuk memperbarui kartu ringkasan data tersimpan secara dinamis.
- Menambahkan umpan balik visual menggunakan `SnackBar` (hijau saat validasi berhasil dan merah saat terjadi kesalahan input) serta pembersihan memori controller melalui `dispose()`.

## [0.1.0] - 2026-11-15

### Added
- Implementasi UI Blueprint KampusKita dan navigasi 3 layar terhubung (`HomePage`, `FeaturePage`, `ProfilePage`) menggunakan `Navigator.push` dan `Navigator.pop`.

## [0.0.0] - 2026-11-15

### Added
- Struktur awal aplikasi (`lib/main.dart` dan `lib/home_page.dart`) serta tampilan *prototype* beranda.

## v1.1 - API/Data Extension
Tanggal: 1 Desember 2026
MAAF baru di kerjakan soalnya dari kemarin pusing mau ngerjakan dari mana
Perubahan:
- Menambahkan sumber data REST API publik (`https://jsonplaceholder.typicode.com/todos`) menggunakan package `http`.
- Membuat model data `TaskItem` (`lib/models/task_item.dart`) dengan `TaskItem.fromJson`.
- Membuat service `TaskApiService` (`lib/services/task_api_service.dart`) dengan `http.get`, timeout 10 detik, dan JSON parsing.
- Membuat halaman `ApiTaskPage` (`lib/pages/api_task_page.dart`) dengan `FutureBuilder` untuk menangani loading state, error state, empty state, dan data state, ditambah fitur pencarian dan reset pencarian.
- Menambahkan akses navigasi ke halaman data REST API dari `HomePage`.
- Memperbarui `README.md`, `CHANGELOG.md`, dan `AI_USAGE.md`.

Bukti:
- Screenshot data tampil tersedia.
- Screenshot/video loading, error, atau empty/tidak ditemukan tersedia.
- Commit/tag Git tersedia.
- Catatan kendala dan solusi tersedia.