# World Explorer

## Deskripsi Aplikasi

World Explorer merupakan aplikasi mobile berbasis Flutter yang menyediakan informasi mengenai berbagai negara di dunia serta membantu pengguna dalam mencari destinasi dan merencanakan perjalanan. Aplikasi ini dikembangkan dengan memanfaatkan REST API untuk mengambil data negara dan kota, serta penyimpanan lokal untuk mengelola data pengguna dan perjalanan.

## Fitur Utama Aplikasi

Fitur utama yang terdapat pada aplikasi World Explorer meliputi:

1. **Daftar Negara** – Menampilkan daftar negara dari berbagai belahan dunia.
2. **Pencarian Negara** – Memudahkan pengguna mencari negara berdasarkan nama.
3. **Detail Negara** – Menampilkan informasi lengkap mengenai negara yang dipilih.
4. **Pengambilan Data API** – Mengambil dan menampilkan data negara dari API countries.dev.

## Fitur dan Halaman Baru yang Ditambahkan pada UAS

Pengembangan aplikasi pada UAS menambahkan beberapa fitur dan halaman baru, yaitu:

1. **Explore** – Halaman untuk menjelajahi informasi dan destinasi.
2. **Daftar Kota** – Menampilkan daftar kota berdasarkan negara yang dipilih.
3. **Detail Kota** – Menampilkan informasi mengenai kota yang dipilih.
4. **Favorite** – Menyimpan negara pilihan pengguna.
5. **Wishlist** – Menyimpan daftar tujuan perjalanan yang direncanakan.
6. **Trip Completed** – Menampilkan perjalanan yang telah ditandai selesai.
7. **World Map** – Menampilkan peta dunia untuk membantu pengguna mengenali lokasi.
8. **Travel Tips** – Menyediakan informasi dan tips perjalanan.
9. **Profil** – Mengelola informasi profil pengguna.
10. **Pengingat Perjalanan** – Memberikan notifikasi pengingat perjalanan secara lokal.

## Teknologi dan Package yang Digunakan

Aplikasi ini dikembangkan menggunakan teknologi dan package berikut:

- **Flutter** – Framework untuk pengembangan aplikasi mobile.
- **Dart** – Bahasa pemrograman yang digunakan.
- **http** – Menghubungkan aplikasi dengan REST API.
- **shared_preferences** – Menyimpan data secara lokal.
- **google_fonts** – Menggunakan variasi jenis huruf.
- **image_picker** – Memilih gambar dari perangkat.
- **path_provider** – Mengakses lokasi penyimpanan perangkat.
- **flutter_map** – Menampilkan peta pada aplikasi.
- **latlong2** – Mengelola koordinat geografis.
- **geolocator** – Mengakses informasi lokasi perangkat.
- **flutter_local_notifications** – Menampilkan notifikasi lokal.
- **timezone** – Mengelola zona waktu untuk penjadwalan notifikasi.
- **flutter_timezone** – Mengakses zona waktu perangkat.
- **cupertino_icons** – Menyediakan ikon bergaya Cupertino.

**Sumber data dan peta:**
- Countries.dev API – Menyediakan data negara dan kota.
- OpenStreetMap – Menyediakan data peta yang digunakan pada fitur World Map.

## Langkah Menjalankan Aplikasi

1. Pastikan Flutter dan Dart sudah terpasang pada komputer.
2. Clone repositori GitHub World Explorer.
3. Buka folder project menggunakan Android Studio atau Visual Studio Code.
4. Buka terminal pada folder project.
5. Jalankan perintah berikut untuk mengunduh seluruh dependency:

```bash
flutter pub get
```

6. Hubungkan perangkat Android atau jalankan emulator.
7. Jalankan aplikasi menggunakan perintah:

```bash
flutter run
```

## Repository

Project ini merupakan hasil pengembangan aplikasi World Explorer dari versi UTS dengan penambahan fitur dan halaman baru untuk memenuhi tugas Ujian Akhir Semester (UAS) mata kuliah Pemrograman Mobile.