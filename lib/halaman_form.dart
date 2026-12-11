import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'daftar_tugas.dart';
import 'format.dart';

/// Validator, kolom wajib diisi
String? _wajibIsi(String? nilai) {
  return (nilai == null || nilai.trim().isEmpty) ? 'Wajib diisi' : null;
}

/// Form tambah tugas, stateful karena memegang controller dan tanggal
class HalamanForm extends StatefulWidget {
  const HalamanForm({super.key});

  @override
  State<HalamanForm> createState() => _HalamanFormState();
}

class _HalamanFormState extends State<HalamanForm> {
  final GlobalKey<FormState> _kunci = GlobalKey<FormState>();
  late final TextEditingController _judul;
  late final TextEditingController _mataKuliah;
  late DateTime _tenggat; // state lokal hanya dipakai halaman ini

  @override
  void initState() {
    super.initState(); // dipanggil sekali, saat State dibuat
    _judul = TextEditingController();
    _mataKuliah = TextEditingController();
    _tenggat = DateUtils.dateOnly(DateTime.now().add(const Duration(days: 7)));
  }

  @override
  void dispose() {
    // Controller wajib dibuang agar tidak terjadi kebocoran memori
    _judul.dispose();
    _mataKuliah.dispose();
    super.dispose();
  }

  Future<void> _pilihTanggal() async {
    final DateTime sekarang = DateTime.now();
    final DateTime? hasil = await showDatePicker(
      context: context,
      initialDate: _tenggat,
      firstDate: DateTime(sekarang.year - 1),
      lastDate: DateTime(sekarang.year + 2),
    );
    if (hasil == null || !mounted) return;
    setState(() {
      _tenggat = hasil;
    });
  }

  void _simpan() {
    if (!(_kunci.currentState?.validate() ?? false)) return;

    // read, aksi sekali jalan, tidak perlu mendengarkan perubahan
    context.read<DaftarTugas>().tambah(
      judul: _judul.text.trim(),
      mataKuliah: _mataKuliah.text.trim(),
      tenggat: _tenggat,
    );
    context.pop(); // kembali ke halaman sebelumnya
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Tugas')),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _kunci,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFormField(
                    controller: _judul,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(
                      labelText: 'Judul tugas',
                      border: OutlineInputBorder(),
                    ),
                    validator: _wajibIsi,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _mataKuliah,
                    decoration: const InputDecoration(
                      labelText: 'Mata kuliah',
                      border: OutlineInputBorder(),
                    ),
                    validator: _wajibIsi,
                  ),
                  const SizedBox(height: 16),
                  OutlinedButton.icon(
                    onPressed: _pilihTanggal,
                    icon: const Icon(Icons.event),
                    label: Text('Tenggat: ${formatTanggal(_tenggat)}'),
                  ),
                  const SizedBox(height: 24),
                  FilledButton(onPressed: _simpan, child: const Text('Simpan')),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
