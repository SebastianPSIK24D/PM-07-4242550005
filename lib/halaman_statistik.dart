import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'daftar_tugas.dart';

/// Ringkasan jumlah dan persentase tugas, otomatis ikut berubah
class HalamanStatistik extends StatelessWidget {
  const HalamanStatistik({super.key});

  @override
  Widget build(BuildContext context) {
    // watch, statistik dibangun ulang setiap state bersama berubah
    final DaftarTugas data = context.watch<DaftarTugas>();
    final TextTheme teks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Statistik')),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Row(
                children: [
                  Expanded(
                    child: _KartuAngka(label: 'Total', nilai: '${data.total}'),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _KartuAngka(
                      label: 'Selesai',
                      nilai: '${data.jumlahSelesai}',
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _KartuAngka(
                      label: 'Aktif',
                      nilai: '${data.jumlahAktif}',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Persentase selesai', style: teks.titleMedium),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: data.persenSelesai / 100,
                        minHeight: 10,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${data.persenSelesai.toStringAsFixed(0)}%',
                        style: teks.headlineSmall,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Kartu satu angka statistik
class _KartuAngka extends StatelessWidget {
  const _KartuAngka({required this.label, required this.nilai});

  final String label;
  final String nilai;

  @override
  Widget build(BuildContext context) {
    final TextTheme teks = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          children: [
            Text(nilai, style: teks.headlineMedium),
            Text(label, style: teks.bodyMedium),
          ],
        ),
      ),
    );
  }
}