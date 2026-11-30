# Laporan Praktikum MVC dan MVVM Flutter

**Nama / NIM / Kelas:** _isi di sini_
**Repository dan commit:** _tautan_

## Cara menjalankan

    flutter pub get
    flutter analyze
    flutter test
    flutter run -d chrome

## Tabel perbandingan

| Pertanyaan | MVC | MVVM |
|---|---|---|
| Class dan metode yang menerima aksi filter serta menyimpan pilihan | `_LayarMvcState._ubahFilter` meneruskan ke `PengendaliTugas.ubahFilterBelumSelesai`; field `_filterBelumSelesai` ada di Controller. | `TugasViewModel.ubahFilterBelumSelesai` menerima aksi dan menyimpan `_filterBelumSelesai`. |
| Pemicu rebuild | `setState()` di `_ubahFilter` pada `layar_mvc.dart`. | `notifyListeners()` di `ubahFilterBelumSelesai`, didengar `ListenableBuilder`. |
| Hasil percobaan menghapus pemicu | _Isi hasil nyata: hapus `setState` pada `_ubahFilter`, jalankan `flutter test test/filter_test.dart`, catat kegagalan (chip/daftar tidak berubah), lalu kembalikan._ | _Isi hasil nyata: hapus `notifyListeners()` pada `ubahFilterBelumSelesai`, jalankan test, catat kegagalan, lalu kembalikan._ |

## Kapan memilih masing-masing pola

**MVC (setState):** cocok untuk form satu layar dengan sedikit aksi. Kelebihan: alur callback dan rebuild terbaca di satu file. Risiko: setiap aksi baru wajib diikuti `setState`; yang terlupa mengubah data tanpa mengubah layar (lihat `_tambah` dan `_ubahFilter`).

**MVVM (ChangeNotifier):** cocok untuk layar dengan filter, ringkasan, dan pesan error yang saling terkait. Kelebihan: `daftarTerlihat`, `jumlahSelesai`, `galat`, dan `filterBelumSelesai` tersedia dari satu sumber state dan notifikasinya bisa diuji tanpa UI (`logika_test.dart`). Biaya: harus memastikan `notifyListeners()` dipanggil dan ViewModel di-`dispose()`.

## Keluaran terminal

_Tempel ringkasan `flutter analyze` dan `flutter test` (target 7 test lulus), plus potongan kegagalan saat pemicu rebuild dihapus sementara._
