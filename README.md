# Tugas Rutin 5 - Halaman Menu UMKM Kuliner Medan

## (a) Identitas Mahasiswa
* **Nama:** Hafizham Mufti Siregar
* **NIM:** 4243250020
* **Kelas:** PSIK 24D
* **Mata Kuliah:** Pemrograman Mobile

---

## (b) Tangkapan Layar Mode Terang dan Mode Gelap

### Mode Terang (Light Mode)
<img width="1031" height="659" alt="terang" src="https://github.com/user-attachments/assets/828afa37-1179-404a-9431-0856b11ba691" />


### Mode Gelap (Dark Mode)
<img width="1014" height="631" alt="gelap" src="https://github.com/user-attachments/assets/5e234a1d-9be7-49c6-a21a-922317e5a72b" />


---

## (c) Diagram Widget Tree (Stateless & Stateful)
Stateless yang bergaris merah dan Stateful yang bergaris biru
<img width="796" height="542" alt="widgettree" src="https://github.com/user-attachments/assets/9ff16e66-d04a-4738-8aab-029c76455cd1" />


---

## (d) Penjelasan Arsitektur Flutter & Pemilihan Widget

Dalam arsitektur Flutter, proses rendering tampilan bekerja melalui tiga pohon utama yang saling terhubung. Widget Tree berperan sebagai cetak biru (blueprint) konfigurasi antarmuka yang bersifat immutable (tidak dapat diubah langsung). Dari cetak biru tersebut, Flutter membangun Element Tree yang bertugas mengelola siklus hidup (lifecycle) serta mempertahankan state di memori saat terjadi pembaruan tampilan. Selanjutnya, Render Tree bertanggung jawab menghitung ukuran tata letak (layout constraints) dan menggambar piksel aktual ke layar perangkat.

Pada aplikasi ini, komponen `UmkmKulinerApp`, `HalamanMenuUmkm`, dan `KartuMenu` dirancang menggunakan StatelessWidget karena seluruh informasi yang ditampilkan—seperti profil usaha, alamat kontak, nama menu, harga, dan kategori `Chip`—bersifat statis dari data awal dan tidak mengalami perubahan internal akibat interaksi pengguna. Sebaliknya, komponen `TombolFavorit` dipisahkan menjadi StatefulWidget kecil yang mandiri karena status ikon hati (`_isFavorit`) harus berubah secara dinamis ketika ditekan. Pemisahan ini membuat pemanggilan `setState()` hanya me-rebuild ikon tombol tersebut tanpa membebani seluruh halaman menu.

---

## (e) Pernyataan Penggunaan AI
Dalam pengerjaan tugas ini, saya menggunakan bantuan asisten AI (Gemini) untuk memverifikasi penerapan tema Material 3 (`ColorScheme.fromSeed`), menyusun pengujian otomatis `widget_test.dart`, serta merapikan struktur dokumentasi. Seluruh kode telah diuji coba dengan `flutter analyze` dan `flutter test` secara mandiri.
