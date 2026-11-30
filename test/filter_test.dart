import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prak_arsitektur_tugas/main.dart';

void main() {
  for (final mode in ['MVC', 'MVVM']) {
    testWidgets('$mode filter Belum selesai menyaring daftar', (tester) async {
      await tester.pumpWidget(const AplikasiTugas());
      await tester.tap(find.text('Buka $mode'));
      await tester.pumpAndSettle();

      final input = find.byKey(const ValueKey('judul-tugas'));
      final tambah = find.text('Tambah tugas');
      final chip = find.byKey(const ValueKey('filter-belum-selesai'));

      // Tambah dua tugas lalu centang tugas pertama.
      for (final judul in ['Rancang UI Flutter', 'Catat hasil pengujian']) {
        await tester.enterText(input, judul);
        await tester.tap(tambah);
        await tester.pumpAndSettle();
      }
      expect(find.text('Rancang UI Flutter'), findsOneWidget);
      expect(find.text('Catat hasil pengujian'), findsOneWidget);
      expect(find.text('0 dari 2 selesai'), findsOneWidget);

      await tester.tap(find.byType(CheckboxListTile).first);
      await tester.pumpAndSettle();
      expect(find.text('1 dari 2 selesai'), findsOneWidget);

      // Filter aktif: hanya tugas yang belum selesai.
      await tester.tap(chip);
      await tester.pumpAndSettle();
      expect(tester.widget<FilterChip>(chip).selected, isTrue);
      expect(find.text('Rancang UI Flutter'), findsNothing);
      expect(find.text('Catat hasil pengujian'), findsOneWidget);
      expect(find.text('1 dari 2 selesai'), findsOneWidget);

      // Filter mati: semua tampil, tugas pertama masih tercentang.
      await tester.tap(chip);
      await tester.pumpAndSettle();
      expect(tester.widget<FilterChip>(chip).selected, isFalse);
      expect(find.text('Rancang UI Flutter'), findsOneWidget);
      expect(find.text('Catat hasil pengujian'), findsOneWidget);
      expect(
        tester.widget<CheckboxListTile>(find.byType(CheckboxListTile).first).value,
        isTrue,
      );

      // Filter aktif lagi, centang tugas kedua -> empty state.
      await tester.tap(chip);
      await tester.pumpAndSettle();
      await tester.tap(find.byType(CheckboxListTile));
      await tester.pumpAndSettle();
      expect(find.text('Tidak ada tugas yang belum selesai.'), findsOneWidget);
      expect(find.text('2 dari 2 selesai'), findsOneWidget);
    });
  }
}
