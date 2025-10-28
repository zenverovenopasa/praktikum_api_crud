# Laporan Praktikum: CRUD API dengan Flutter

Dokumentasi ini merupakan template laporan praktikum untuk proyek Flutter "praktikum_api_crud". README berisi tujuan praktikum, dasar teori singkat, langkah-langkah implementasi (dengan placeholder untuk screenshot), analisis kode, serta kesimpulan dan saran.

## Prasyarat

- Flutter SDK terpasang dan tersedia di PATH
- Perangkat target (emulator/simulator atau perangkat fisik) atau browser (untuk web)
- Koneksi internet untuk mengunduh dependencies

Contoh perintah untuk menyiapkan dan menjalankan aplikasi (PowerShell):

```powershell
flutter pub get
```

## Tujuan Praktikum

1. Mempelajari konsep komunikasi client-server menggunakan API (HTTP).
2. Mengimplementasikan operasi CRUD (Create, Read, Update, Delete) pada aplikasi Flutter yang berkomunikasi dengan REST API.
3. Menggunakan package `http` untuk melakukan request dan memproses respon JSON.
4. Mengorganisir model data dan pemisahan tanggung jawab (API service, model, UI).

## Dasar Teori (singkat)

### API
API (Application Programming Interface) adalah antarmuka yang memungkinkan dua aplikasi berkomunikasi. Di praktik ini, aplikasi Flutter bertindak sebagai client yang meminta data ke server melalui API.

### REST
REST (Representational State Transfer) adalah gaya arsitektur untuk membangun layanan web. Endpoint REST biasa menggunakan HTTP verbs: GET (ambil data), POST (buat data), PUT/PATCH (ubah data), DELETE (hapus data).

### JSON
JSON (JavaScript Object Notation) adalah format teks ringan untuk pertukaran data; umum dipakai sebagai payload request/response diAPI.

### Package `http` (Flutter/Dart)
Package `http` menyediakan API untuk membuat HTTP request (GET/POST/PUT/DELETE). Biasanya response di-decode dari JSON menggunakan `dart:convert` (jsonDecode/jsonEncode), lalu diubah menjadi model Dart.

## Langkah-langkah Implementasi (disertai placeholder screenshot)

> Catatan: simpan screenshot pada folder `assets/screenshots/` atau `docs/screenshots/` dan ganti path di bawah dengan file yang sebenarnya saat menyusun laporan.

1. Setup proyek dan dependency

	 - Jalankan `flutter pub get` untuk mengunduh dependency.
	 - Screenshot: `assets/screenshots/01_pub_get.png` (terminal yang menampilkan "exit code 0" atau sukses)

2. Struktur file penting

	 - `lib/main.dart` — entry point aplikasi, inisialisasi route dan tema.
	 - `lib/api_service.dart` — berisi fungsi untuk memanggil endpoint API (GET, POST, PUT, DELETE) menggunakan `http`.
	 - `lib/user_model.dart` — model data `User` dengan `fromJson` dan `toJson`.
	 - `lib/add_user_page.dart` — halaman untuk menambah user (form input dan submit ke API).
	 - `lib/edit_user_page.dart` — halaman untuk mengedit user.

	 - Screenshot: `assets/screenshots/02_project_structure.png` (tree folder / file list)

3. Menjalankan aplikasi dan melihat daftar pengguna (Read)

	 - Jalankan aplikasi, buka halaman utama yang menampilkan daftar user hasil GET dari API.
	 - Screenshot: `assets/screenshots/03_list_users.png` (tampilan daftar user)

4. Menambah data (Create)

	 - Buka `Add User`, isi form, submit. Pastikan API menerima POST dan mengembalikan data baru.
	 - Screenshot: `assets/screenshots/04_add_user.png` (form plus hasil setelah refresh)

5. Mengedit data (Update)

	 - Pilih user, buka halaman Edit, ubah field, simpan.
	 - Screenshot: `assets/screenshots/05_edit_user.png` (form edit dan hasil)

6. Menghapus data (Delete)

	 - Pada daftar, klik tombol hapus untuk mengirim request DELETE.
	 - Screenshot: `assets/screenshots/06_delete_user.png` (konfirmasi dan hasil)

## Analisis Kode (bagian penting)

Berikut penjelasan ringkas bagian kode yang penting. Nama file sesuai yang ada di folder `lib/`.

- `lib/api_service.dart`
	- Fungsi utama: mengirim request HTTP ke server.
	- Umumnya ada fungsi seperti `Future<List<User>> getUsers()`, `Future<User> createUser(User)`, `Future<User> updateUser(User)`, `Future<bool> deleteUser(int id)`.
	- Menggunakan `http.get`, `http.post`, `http.put`/`http.patch`, `http.delete`.
	- Pastikan header `Content-Type: application/json` saat mengirim body JSON.

- `lib/user_model.dart`
	- Model `User` berisi field (mis. id, name, email, phone).
	- Metode `User.fromJson(Map<String, dynamic> json)` untuk parsing response JSON.
	- Metode `Map<String, dynamic> toJson()` untuk membangun body request.

- `lib/main.dart`
	- Inisialisasi `MaterialApp` dan rute.
	- Memastikan home mengarah ke halaman yang memanggil `api_service.getUsers()` pada `initState()` atau via `FutureBuilder`.

- `lib/add_user_page.dart` dan `lib/edit_user_page.dart`
	- Mengandung `Form` dengan `TextFormField` dan validasi sederhana (required, format email).
	- Saat submit, kumpulkan nilai form, panggil `api_service.createUser()` atau `api_service.updateUser()` lalu kembali ke halaman daftar dan refresh data.

Catatan implementasi dan pengecualian umum:

- Tangani error jaringan dengan try/catch dan tampilkan pesan pengguna (SnackBar/AlertDialog).
- Tampilkan indikator loading (CircularProgressIndicator) saat menunggu respon.
- Validasi input sebelum mengirim request.

## Lampiran: Daftar screenshot yang disarankan

![List](assets/screenshot/list.jpg)
![Add](assets/screenshot/tambah.jpg)
![Edit](assets/screenshot/edit.jpg)
![Delete](assets/screenshot/delete.jpg)

## Cara Menjalankan Aplikasi (singkat)

1. Buka terminal di root proyek (`d:\praktikum_api_crud`).
2. Install dependency:

```powershell
flutter pub get
```

3. Jalankan pada perangkat pilihan:

```powershell
flutter run 
```

Jika API backend berjalan di localhost, perhatikan konfigurasi CORS pada backend (untuk platform web) dan gunakan IP yang dapat diakses oleh emulator/device (mis. 10.0.2.2 untuk Android emulator jika backend di host lokal).

## Kesimpulan dan Saran

- Kesimpulan:
	- Praktikum ini mengajarkan alur dasar integrasi Flutter dengan REST API untuk operasi CRUD.
	- Pemisahan model, service, dan UI membuat kode lebih terstruktur dan mudah dipelihara.

- Saran:
	- Tambahkan handling error yang lebih lengkap (retry/backoff, offline caching).
	- Tambahkan unit test untuk `api_service` dan model parsing.
	- Pertimbangkan penggunaan package seperti `dio` untuk fitur lebih lanjut (interceptor, timeout, logging) atau `provider`/`riverpod` untuk state management.

