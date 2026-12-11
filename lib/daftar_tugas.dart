// Model tugas kuliah dan state bersamanya (ChangeNotifier untuk Provider).

import 'package:flutter/foundation.dart';

/// Satu tugas kuliah. Immutable: perubahan dibuat lewat [copyWith].
class TugasKuliah {
  const TugasKuliah({
    required this.id,
    required this.judul,
    required this.mataKuliah,
    required this.tenggat,
    this.selesai = false,
  });

  final int id;
  final String judul;
  final String mataKuliah;
  final DateTime tenggat;
  final bool selesai;

  /// Salinan tugas ini dengan status [selesai] yang diganti.
  TugasKuliah copyWith({bool? selesai}) {
    return TugasKuliah(
      id: id,
      judul: judul,
      mataKuliah: mataKuliah,
      tenggat: tenggat,
      selesai: selesai ?? this.selesai,
    );
  }
}

/// State bersama: daftar tugas yang dipakai banyak halaman.
class DaftarTugas extends ChangeNotifier {
  final List<TugasKuliah> _tugas = [];
  int _idBerikut = 1;

  /// Daftar tugas (tidak bisa diubah dari luar).
  List<TugasKuliah> get semua => List.unmodifiable(_tugas);

  int get total => _tugas.length;
  int get jumlahSelesai => _tugas.where((t) => t.selesai).length;
  int get jumlahAktif => total - jumlahSelesai;

  /// Persentase tugas selesai (0-100); 0 jika belum ada tugas.
  double get persenSelesai => total == 0 ? 0 : jumlahSelesai / total * 100;

  /// Menambah tugas baru yang berstatus aktif.
  void tambah({
    required String judul,
    required String mataKuliah,
    required DateTime tenggat,
  }) {
    _tugas.add(
      TugasKuliah(
        id: _idBerikut++,
        judul: judul,
        mataKuliah: mataKuliah,
        tenggat: tenggat,
      ),
    );
    notifyListeners();
  }

  /// Mengubah status tugas berid [id]; bawaannya ditandai selesai.
  void tandaiSelesai(int id, {bool selesai = true}) {
    final int indeks = _tugas.indexWhere((t) => t.id == id);
    if (indeks == -1) return;
    _tugas[indeks] = _tugas[indeks].copyWith(selesai: selesai);
    notifyListeners();
  }

  /// Menghapus tugas berid [id].
  void hapus(int id) {
    final int sebelum = _tugas.length;
    _tugas.removeWhere((t) => t.id == id);
    if (_tugas.length != sebelum) notifyListeners();
  }
}
