# pm-tugas-02-4241250021

## Tugas Rutin 2 — Aplikasi Kasir Console

## Identitas

- Nama: Zevan Irfandi Surbakti
- NIM: 4241250021
- Kelas: PSIK24C
- Mata Kuliah: Pemrograman Mobile (3KOM40215), Semester 5
- Dosen: Adidtya Perdana, S.T., M.Kom
- Program Studi Ilmu Komputer, FMIPA, Universitas Negeri Medan

## Menjalankan aplikasi

Pastikan Dart SDK sudah terpasang, lalu jalankan dari folder proyek:

```powershell
KATALOG TOKO OLEH-OLEH MEDAN
Kode  Nama                           Harga
------------------------------------------
P01   Kopi Sidikalang 250 g       Rp45.000
P02   Kopi Gayo 250 g             Rp55.000
P03   Teh Kayu Aro 100 g          Rp25.000
P04   Gula Aren 500 g             Rp30.000
P05   Bolu Meranti                Rp80.000
------------------------------------------
Pesanan (contoh: P01x2, P03x1): p01x2, p04x1

==================================================
STRUK BELANJA
==================================================
Nama                         Harga  Qty   Subtotal
--------------------------------------------------
Kopi Sidikalang 250 g     Rp45.000    2   Rp90.000
Gula Aren 500 g           Rp30.000    1   Rp30.000
--------------------------------------------------
Total                                    Rp120.000
Diskon 10%                               -Rp12.000
Jumlah bayar                             Rp108.000
==================================================
Kategori dibeli : Kopi, Pemanis
```

Program ini berjalan di terminal dan tidak membutuhkan Android Studio.

## Bukti skenario

### Pesanan valid

Input: `P01x2, P03x1`

```text
Total                         Rp115.000
Diskon 10%                    -Rp11.500
Jumlah bayar                  Rp103.500
Kategori dibeli : Kopi, Teh
```

### Pesanan dengan kode dan jumlah tidak valid

Input: `P01x1, P99x2, P03xabc`

```text
KATALOG TOKO
==================================================
Kode    Nama                                Harga
--------------------------------------------------
P01     Kopi Sidikalang 250 g               45000
P02     Kopi Gayo 250 g                     55000
P03     Teh Kayu Aro 100 g                  25000
P04     Gula Aren 500 g                     30000
P05     Bolu Meranti                        80000
==================================================
Pesanan (contoh: P01x2, P03x1): P01x1, P99x2, P03xabc

==================================================
STRUK BELANJA
==================================================
Kopi Sidikalang 250 g x1                      Rp45.000
--------------------------------------------------
Total                                          Rp45.000
Diskon 10%                                         Rp0
Jumlah bayar                                   Rp45.000
==================================================
Kategori dibeli: Kopi
Item ditolak : P99x2 (kode tidak ditemukan); P03xabc (jumlah tidak valid)
```

## Penjelasan `var`, `final`, `const`, dan null safety

`var` dipakai ketika tipe variabel dapat disimpulkan dari nilai awal dan nilainya mungkin berubah; contohnya variabel perulangan saat menyusun format rupiah (`lib/kasir.dart`, baris 26). `final` membatasi variabel agar hanya dapat diberi nilai sekali, termasuk nilai yang baru diketahui saat program berjalan, seperti input terminal (`bin/pm_tugas_02_4241250021.dart`, baris 19). `const` digunakan untuk data yang nilainya sudah tetap sejak kompilasi, seperti katalog produk (`lib/kasir.dart`, baris 15).

Null safety membantu mencegah program menggunakan nilai kosong tanpa pemeriksaan. Hasil `int.tryParse` memiliki kemungkinan `null`, sehingga jumlah dicek sebelum dipakai (`lib/kasir.dart`, baris 51–55). Pencarian produk pada `Map` juga menghasilkan nilai nullable; jika kode tidak ditemukan, item dicatat sebagai pesanan ditolak sebelum program melanjutkan (`lib/kasir.dart`, baris 57–63). Input terminal dilindungi dengan `?? ''` jika tidak ada baris yang dibaca (`bin/pm_tugas_02_4241250021.dart`, baris 19). Dengan pemeriksaan ini, input salah tidak menghentikan transaksi yang valid.

## Penggunaan AI

AI assistant (Copilot SDK di VS Code) digunakan untuk membantu menyusun dan memeriksa implementasi serta dokumentasi. Kode telah dilengkapi pengujian otomatis.

## Pengujian

```powershell
dart test
dart analyze
```
