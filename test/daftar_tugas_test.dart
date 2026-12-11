import 'package:flutter_test/flutter_test.dart';
import 'package:pm_tugas_07_4242550005/daftar_tugas.dart';

void main() {
  late DaftarTugas daftar;

  setUp(() {
    daftar = DaftarTugas();
  });

  /// Menambah satu tugas contoh.
  void tambahContoh([String judul = 'Laporan praktikum']) {
    daftar.tambah(
      judul: judul,
      mataKuliah: 'Pemrograman Mobile',
      tenggat: DateTime(2026, 12, 31),
    );
  }

  test('tambah menambah tugas dan semuanya berstatus aktif', () {
    tambahContoh('A');
    tambahContoh('B');

    expect(daftar.total, 2);
    expect(daftar.jumlahAktif, 2);
    expect(daftar.jumlahSelesai, 0);
  });

  test('tandaiSelesai mengubah jumlah dan persentase', () {
    for (var i = 0; i < 4; i++) {
      tambahContoh('Tugas $i');
    }
    final int id = daftar.semua.first.id;

    daftar.tandaiSelesai(id);
    expect(daftar.jumlahSelesai, 1);
    expect(daftar.jumlahAktif, 3);
    expect(daftar.persenSelesai, 25);

    daftar.tandaiSelesai(id, selesai: false);
    expect(daftar.jumlahSelesai, 0);
  });

  test('hapus menghapus tugas sesuai id', () {
    tambahContoh('A');
    tambahContoh('B');
    final int idA = daftar.semua.first.id;

    daftar.hapus(idA);

    expect(daftar.total, 1);
    expect(daftar.semua.single.judul, 'B');
  });

  test('persenSelesai bernilai 0 saat belum ada tugas', () {
    expect(daftar.persenSelesai, 0);
  });

  test('listener diberi tahu setiap state berubah', () {
    var panggilan = 0;
    daftar.addListener(() {
      panggilan++;
    });

    tambahContoh();
    final int id = daftar.semua.first.id;
    daftar.tandaiSelesai(id);
    daftar.hapus(id);

    expect(panggilan, 3);
  });
}
