Nama: Duwi wiji rahayu
Kelas: TRPL 2D
Mata Kuliah: Pemrograman Perangkat Bergerak

Cara menjalankan Starter Praktikum Arsitektur Tugas ini yaitu
- flutter pub get
- flutter test
- flutter run -d chrome

## Pengujian Pemicu Rebuild pada Flutter

### 1. Pengujian Sebelum Pemicu Rebuild Dipulihkan

Pada tahap ini, dilakukan pengujian terhadap mekanisme pembaruan antarmuka sebelum pemicu rebuild dipulihkan. Pengujian bertujuan untuk mengetahui apakah perubahan data dapat ditampilkan secara langsung pada UI.

**Class dan metode yang diuji:**
- MVC: `_LayarMvcState`
- Metode `setState()` pada proses perubahan state.
- MVVM: `TugasViewModel`
- Metode `ubahFilter()` dan `notifyListeners()`.
- Widget `PanelTugas` sebagai komponen antarmuka.

**Hasil percobaan:**

Ketika data tugas atau filter mengalami perubahan, antarmuka belum diperbarui secara otomatis apabila mekanisme pemicu rebuild tidak dijalankan. Akibatnya, tampilan masih menunjukkan kondisi sebelumnya meskipun data telah mengalami perubahan.

### 2. Pengujian Setelah Pemicu Rebuild Dipulihkan

Pada tahap ini, mekanisme pemicu rebuild dipulihkan untuk memastikan bahwa perubahan data dapat ditampilkan kembali pada antarmuka aplikasi.

**Class dan metode yang diuji:**
- MVC: `_LayarMvcState`
- Metode `setState()` untuk memicu pembaruan UI.
- MVVM: `TugasViewModel`
- Metode `notifyListeners()` untuk memberi notifikasi kepada widget yang berlangganan perubahan data.
- Widget `PanelTugas` untuk menampilkan data tugas yang telah diperbarui.

**Hasil percobaan:**

Setelah pemicu rebuild dipulihkan, perubahan data tugas dan filter dapat ditampilkan pada antarmuka. Pada implementasi MVC, pembaruan UI dilakukan melalui `setState()`, sedangkan pada implementasi MVVM pembaruan dilakukan melalui `notifyListeners()` yang memicu widget terkait untuk membangun ulang tampilannya.

### 3. Kesimpulan

Berdasarkan pengujian, pemicu rebuild memiliki peran penting dalam menjaga kesesuaian antara data dan tampilan aplikasi. Pada arsitektur MVC, mekanisme rebuild dilakukan menggunakan `setState()`, sedangkan pada arsitektur MVVM mekanisme tersebut dilakukan melalui `notifyListeners()` pada `TugasViewModel`.

Pemulihan pemicu rebuild memungkinkan antarmuka menampilkan perubahan data secara tepat sehingga interaksi pengguna, seperti menambahkan tugas, mengubah status tugas, dan mengaktifkan filter, dapat ditampilkan sesuai dengan kondisi data terbaru.

Bukti: 
1. ![alt text](<screenshot/Screenshot 2026-11-30 134342.png>)
2. ![alt text](<screenshot/Screenshot 2026-11-30 134405.png>)
3. ![alt text](<screenshot/Screenshot 2026-11-30 134416.png>)
4. ![alt text](<screenshot/Screenshot 2026-11-30 134440.png>)
Keluaran Terminal:
1. Flutter analyze: Analyzing prak_arsitektur_tugas...                                      
   No issues found! (ran in 1.2s)
2. Flutter test: 00:03 +5: All tests passed!