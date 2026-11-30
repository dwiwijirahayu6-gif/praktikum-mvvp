import 'package:flutter/material.dart';

import '../model/tugas.dart';

class PanelTugas extends StatefulWidget {
  const PanelTugas({
    super.key,
    required this.judul,
    required this.daftar,
    required this.totalTugas,
    required this.jumlahSelesai,
    required this.galat,
    required this.filterBelumSelesai,
    required this.onTambah,
    required this.onUbahStatus,
    required this.onFilterBelumSelesai,
  });

  final String judul;

  /// Daftar yang terlihat (sudah disaring oleh Controller/ViewModel).
  final List<Tugas> daftar;

  /// Total seluruh tugas, dipakai untuk ringkasan dan empty state.
  final int totalTugas;
  final int jumlahSelesai;
  final String? galat;
  final bool filterBelumSelesai;
  final bool Function(String) onTambah;
  final ValueChanged<int> onUbahStatus;
  final ValueChanged<bool> onFilterBelumSelesai;

  @override
  State<PanelTugas> createState() => _PanelTugasState();
}

class _PanelTugasState extends State<PanelTugas> {
  final TextEditingController _input = TextEditingController();

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  void _simpan() {
    if (widget.onTambah(_input.text)) _input.clear();
  }

  String? get _pesanKosong {
    if (widget.totalTugas == 0) return 'Belum ada tugas.';
    if (widget.daftar.isEmpty && widget.filterBelumSelesai) {
      return 'Tidak ada tugas yang belum selesai.';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final pesanKosong = _pesanKosong;
    return Scaffold(
      appBar: AppBar(title: Text(widget.judul)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextField(
            key: const ValueKey('judul-tugas'),
            controller: _input,
            decoration: InputDecoration(
              labelText: 'Judul tugas',
              hintText: 'Contoh: Rancang UI Flutter',
              border: const OutlineInputBorder(),
              errorText: widget.galat,
            ),
            onSubmitted: (_) => _simpan(),
          ),
          const SizedBox(height: 10),
          FilledButton(onPressed: _simpan, child: const Text('Tambah tugas')),
          const SizedBox(height: 22),
          Text(
            '${widget.jumlahSelesai} dari ${widget.totalTugas} selesai',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerLeft,
            child: FilterChip(
              key: const ValueKey('filter-belum-selesai'),
              label: const Text('Belum selesai'),
              selected: widget.filterBelumSelesai,
              onSelected: widget.onFilterBelumSelesai,
            ),
          ),
          const Divider(),
          if (pesanKosong != null) Text(pesanKosong),
          for (final tugas in widget.daftar)
            CheckboxListTile(
              key: ValueKey(tugas.id),
              title: Text(tugas.judul),
              value: tugas.selesai,
              controlAffinity: ListTileControlAffinity.leading,
              onChanged: (_) => widget.onUbahStatus(tugas.id),
            ),
        ],
      ),
    );
  }
}
