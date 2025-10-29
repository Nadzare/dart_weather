# 🌦️ Studi Kasus Dart — Pencarian Cuaca Berdasarkan Nama Kota

## 👤 Identitas
| Keterangan | Data |
|-------------|------|
| **Nama** | Nadzare Kafah |
| **NIM** | H1D023014 |
| **Shift Baru** | F |
| **Shift KRS** | A |

---

## 📘 Deskripsi Program
Proyek ini merupakan studi kasus sederhana untuk menerapkan **materi Pertemuan 7 – Bahasa Pemrograman Dart** dengan membuat aplikasi berbasis terminal yang dapat menampilkan **informasi cuaca berdasarkan nama kota**.

Program ini menggunakan **API Open-Meteo** untuk mengambil data cuaca terkini, seperti suhu, kecepatan angin, dan kondisi cuaca. Hasilnya akan ditampilkan secara langsung di terminal setelah pengguna mengetikkan nama kota yang ingin dicek.

---

## 🎯 Tujuan Pembelajaran
Tujuan dari studi kasus ini adalah agar mahasiswa dapat memahami dan menerapkan berbagai konsep dasar bahasa pemrograman Dart, antara lain:
- Menggunakan **tipe data dasar** (`String`, `int`, `double`, `var`)
- Menggunakan **struktur kontrol** (`if`, `else if`, `else`)
- Membuat dan memanggil **fungsi**
- Menerapkan **konsep kelas dan objek**
- Menggunakan **import** pustaka eksternal (`http`)
- Menangani kesalahan dengan **try–catch**
- Menerapkan **pemrograman asinkron** dengan `async–await`

---

## ⚙️ Alur Jalannya Program

### 1. **Inisialisasi dan Input**
Program diawali dengan menampilkan judul di terminal, kemudian meminta pengguna untuk memasukkan nama kota.  
Data input ini disimpan dalam variabel bertipe `String`. Jika pengguna tidak mengetik apa pun, program akan menampilkan pesan kesalahan dan berhenti.

---

### 2. **Mengambil Data Lokasi (Geocoding)**
Nama kota yang diinput pengguna digunakan untuk memanggil **API Geocoding Open-Meteo**.  
Proses ini dilakukan secara **asinkron** menggunakan `async` dan `await`, agar program tidak berhenti saat menunggu respons dari server.  

API ini akan memberikan koordinat kota berupa **latitude** dan **longitude** yang dibutuhkan untuk mengambil data cuaca.

---

### 3. **Mengambil Data Cuaca**
Setelah koordinat diperoleh, program memanggil **API Cuaca Open-Meteo** menggunakan data latitude dan longitude tadi.  
API ini mengembalikan data dalam format **JSON**, yang kemudian diubah menjadi struktur data Dart menggunakan `jsonDecode`.

Data yang diambil meliputi:
- Nama kota
- Suhu saat ini (°C)
- Kecepatan angin (km/h)
- Kode kondisi cuaca

---

### 4. **Penyimpanan Data Menggunakan Kelas**
Data cuaca yang sudah didapat disimpan ke dalam **kelas `Weather`**, yang berfungsi sebagai *blueprint* untuk menyimpan dan menampilkan hasil.  
Kelas ini memiliki beberapa atribut:
- `city`
- `temperature`
- `windSpeed`
- `condition`

Kelas juga memiliki metode `display()` untuk menampilkan informasi cuaca ke terminal dengan format yang rapi.

---

### 5. **Menentukan Kondisi Cuaca**
Program menggunakan struktur **percabangan `if–else`** untuk menentukan kondisi cuaca berdasarkan kode numerik dari API.  
Contoh:
- `0` → Langit cerah ☀️  
- `1–3` → Sebagian berawan ⛅  
- `51–65` → Hujan 🌧️  
- `95` → Badai petir ⛈️  

Proses ini menunjukkan penerapan **operasi logika dan kontrol alur** seperti yang diajarkan dalam materi.

---

### 6. **Menampilkan Hasil ke Terminal**
Setelah data diproses, hasil akhir ditampilkan di terminal melalui metode `display()`.  
Program menampilkan nama kota, suhu, kecepatan angin, dan deskripsi kondisi cuaca.

---

### 7. **Penanganan Kesalahan (Exception Handling)**
Jika terjadi kesalahan seperti:
- Koneksi internet terputus  
- Nama kota tidak ditemukan  
- API gagal merespons  

Maka program akan menampilkan pesan error menggunakan **blok `try–catch`**, sesuai dengan konsep **eksepsi** dalam bahasa Dart.

---

## 📸 Bukti Output Program
Tampilan hasil output program saat dijalankan di terminal:

![Bukti Output Program](https://github.com/Nadzare/dart_weather/blob/main/docs/weather.png?raw=true)

---

## 🧠 Konsep Dart yang Diterapkan

| Konsep | Penjelasan |
|--------|-------------|
| **Tipe Data** | Menggunakan berbagai tipe data seperti `String`, `int`, dan `double` untuk menyimpan nama kota, suhu, dan data angin. |
| **Struktur Kontrol** | Menggunakan percabangan `if–else` untuk menentukan kondisi cuaca berdasarkan kode dari API. |
| **Fungsi** | Program dibagi menjadi beberapa fungsi seperti `main()`, `fetchWeather()`, dan `getWeatherDescription()` agar modular dan mudah dibaca. |
| **Kelas & Objek** | Kelas `Weather` digunakan untuk menyimpan dan menampilkan data cuaca. |
| **Import** | Mengimpor pustaka eksternal `http` untuk melakukan pemanggilan API. |
| **Eksepsi (Exception Handling)** | Menggunakan `try–catch` untuk menangani kesalahan jaringan atau input. |
| **Async–Await** | Digunakan agar program tetap responsif saat melakukan pemanggilan API. |

---

## 🚀 Cara Menjalankan Program
1. Pastikan **Dart SDK** sudah terinstal:  
   ```bash
   dart --version
