import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'daftar_tugas.dart';
import 'widgets/kartu_tugas.dart';

/// Pilihan filter daftar tugas
enum FilterTugas {
  semua('Semua'),
  aktif('Aktif'),
  selesai('Selesai');

  const FilterTugas(this.label);

  final String label;
}

/// Halaman daftar tugas, stateful untuk menyimpan filter
class HalamanDaftarTugas extends StatefulWidget {
  const HalamanDaftarTugas({super.key});

  @override
  State<HalamanDaftarTugas> createState() => _HalamanDaftarTugasState();
}

class _HalamanDaftarTugasState extends State<HalamanDaftarTugas> {
  // Ephemeral state hanya dipakai halaman ini, jadi cukup setState
  FilterTugas _filter = FilterTugas.semua;

  /// Menyaring sesuai filter, diurutkan dari tenggat terdekat
  List<TugasKuliah> _saring(List<TugasKuliah> semua) {
    final Iterable<TugasKuliah> hasil = switch (_filter) {
      FilterTugas.semua => semua,
      FilterTugas.aktif => semua.where((t) => !t.selesai),
      FilterTugas.selesai => semua.where((t) => t.selesai),
    };
    return hasil.toList()..sort((a, b) => a.tenggat.compareTo(b.tenggat));
  }

  @override
  Widget build(BuildContext context) {
    // watch, daftar dibangun ulang setiap state bersama berubah
    final List<TugasKuliah> tampil = _saring(
      context.watch<DaftarTugas>().semua,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Planner Tugas Kuliah')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/tambah'),
        icon: const Icon(Icons.add),
        label: const Text('Tambah'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Wrap(
                spacing: 8,
                children: [
                  for (final FilterTugas f in FilterTugas.values)
                    FilterChip(
                      label: Text(f.label),
                      selected: _filter == f,
                      onSelected: (_) => setState(() => _filter = f),
                    ),
                ],
              ),
            ),
          ),
          Expanded(
            child: tampil.isEmpty
                ? const _DaftarKosong()
                : ListView.builder(
                    // Ruang bawah agar tombol Tambah tidak menutupi item akhir.
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
                    itemCount: tampil.length,
                    itemBuilder: (context, i) => KartuTugas(tugas: tampil[i]),
                  ),
          ),
        ],
      ),
    );
  }
}

/// Pesan saat tidak ada tugas yang cocok dengan filter
class _DaftarKosong extends StatelessWidget {
  const _DaftarKosong();

  @override
  Widget build(BuildContext context) {
    final ColorScheme skema = Theme.of(context).colorScheme;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.checklist, size: 64, color: skema.onSurfaceVariant),
          const SizedBox(height: 8),
          const Text('Tidak ada tugas'),
        ],
      ),
    );
  }
}
