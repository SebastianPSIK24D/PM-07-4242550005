# Planner Tugas Kuliah

Tugas Rutin 7 - Pemrograman Mobile (3KOM40215)

## Identitas
- **Nama:** Sebastian Saut Marulitua Sinaga
- **NIM:** 4242550005
- **Kelas:** [isi kelas]

## Deskripsi
Aplikasi pencatat tugas kuliah dengan tiga halaman: daftar tugas (dengan
filter), form tambah tugas, dan statistik. State bersama dikelola dengan
Provider (`ChangeNotifier`).

## Tangkapan Layar
| Daftar | Form | Statistik |
|---|---|---|
| ![Daftar](screenshots/daftar.png) | ![Form](screenshots/form.png) | ![Statistik](screenshots/statistik.png) |

## Letak State
```mermaid
flowchart TD
  P["ChangeNotifierProvider<br/>DaftarTugas (BERSAMA)"] --> A[PlannerApp / MaterialApp.router]
  A --> N["KerangkaNavigasi<br/>badge: select jumlahAktif"]
  N --> D["HalamanDaftarTugas<br/>_filter (LOKAL, setState)"]
  N --> S["HalamanStatistik<br/>watch DaftarTugas"]
  A --> F["HalamanForm<br/>controller dan _tenggat (LOKAL)"]
```

| State | Letak | Alasan |
|---|---|---|
| Daftar tugas | Bersama (`DaftarTugas` + Provider) | Dipakai halaman daftar, statistik, dan badge navigasi |
| Filter Semua/Aktif/Selesai | Lokal (`setState`) | Hanya dipakai halaman daftar, tidak perlu bertahan |
| Controller dan tanggal pada form | Lokal (`setState`) | Hanya hidup selama form terbuka |

## Menjalankan Test
```bash
flutter test
```

## Penjelasan

Pada halaman form saya membuat dua `TextEditingController` (judul dan mata
kuliah) di `initState`, sehingga dibuat sekali saat State terbentuk, bukan
setiap `build`. Keduanya dibuang di `dispose` agar tidak terjadi kebocoran
memori setelah halaman ditutup. Tanggal tenggat yang dipilih juga disimpan
sebagai state lokal dengan `setState` karena hanya dipakai halaman itu. Filter
Semua/Aktif/Selesai di halaman daftar juga saya kelola dengan `setState`:
filter adalah ephemeral state yang tidak dibutuhkan halaman lain dan tidak
perlu bertahan.

Daftar tugas adalah state bersama karena dipakai tiga tempat: halaman daftar,
statistik, dan badge di navigasi. Saya memilih Provider dengan `ChangeNotifier`
(`DaftarTugas`) dibanding Cubit karena operasinya sederhana (tambah, tandai
selesai, hapus), sehingga Cubit hanya menambah banyak class state tanpa
manfaat besar. `context.watch` dipakai di `build`, `context.read` di callback
tombol, dan `context.select` pada badge supaya hanya dibangun ulang saat
jumlah tugas aktif berubah. Logika state dipisah dari tampilan sehingga mudah
diuji dengan unit test.

## Pernyataan Penggunaan AI

Saya menggunakan AI sebagai asisten belajar untuk membaca
spesifikasi tugas, menyusun kerangka kode, dan memahami setState, Provider,
serta perbedaan watch, read, dan select. Aplikasi saya jalankan sendiri dan
saya uji dengan menambah, menyelesaikan, dan menghapus tugas, lalu memeriksa
`flutter analyze` dan `flutter test`. Penjelasan di README ini saya tulis
berdasarkan pemahaman saya terhadap kode tersebut.