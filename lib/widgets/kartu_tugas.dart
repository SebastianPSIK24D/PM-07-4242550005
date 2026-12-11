import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../daftar_tugas.dart';
import '../format.dart';

/// Satu baris tugas -> centang selesai, info, dan tombol hapus.
class KartuTugas extends StatelessWidget {
  const KartuTugas({super.key, required this.tugas});

  final TugasKuliah tugas;

  @override
  Widget build(BuildContext context) {
    final ColorScheme skema = Theme.of(context).colorScheme;
    final TextTheme teks = Theme.of(context).textTheme;

    // Terlambat, belum selesai dan tenggatnya sudah lewat.
    final bool terlambat =
        !tugas.selesai &&
        DateUtils.dateOnly(tugas.tenggat)
            .isBefore(DateUtils.dateOnly(DateTime.now()));

    return Card(
      child: ListTile(
        leading: Checkbox(
          value: tugas.selesai,
          // read dipakai di callback, tidak perlu mendengarkan perubahan.
          onChanged: (nilai) => context.read<DaftarTugas>().tandaiSelesai(
            tugas.id,
            selesai: nilai ?? false,
          ),
        ),
        title: Text(
          tugas.judul,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: tugas.selesai
              ? teks.titleMedium?.copyWith(
                  decoration: TextDecoration.lineThrough,
                  color: skema.onSurfaceVariant,
                )
              : teks.titleMedium,
        ),
        subtitle: Text(
          '${tugas.mataKuliah} · Tenggat ${formatTanggal(tugas.tenggat)}'
          '${terlambat ? ' (terlambat)' : ''}',
          style: terlambat ? TextStyle(color: skema.error) : null,
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline),
          tooltip: 'Hapus',
          onPressed: () => context.read<DaftarTugas>().hapus(tugas.id),
        ),
      ),
    );
  }
}
