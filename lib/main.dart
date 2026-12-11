// Planner tugas kuliah dengan state management Provider

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'daftar_tugas.dart';
import 'halaman_daftar_tugas.dart';
import 'halaman_form.dart';
import 'halaman_statistik.dart';

// Tema
const Color warnaBenih = Color(0xFF3949AB);

void main() {
  runApp(
    // State bersama dipasang di atas MaterialApp agar semua halaman bisa mengaksesnya
    ChangeNotifierProvider(
      create: (_) => DaftarTugas(),
      child: const PlannerApp(),
    ),
  );
}

/// Rute dua tab (Tugas, Statistik) dan form tambah di atasnya
final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => KerangkaNavigasi(shell: shell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/',
              builder: (context, state) => const HalamanDaftarTugas(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/statistik',
              builder: (context, state) => const HalamanStatistik(),
            ),
          ],
        ),
      ],
    ),
    // Di luar shell, form tampil layar penuh tanpa navigasi bawah
    GoRoute(
      path: '/tambah',
      builder: (context, state) => const HalamanForm(),
    ),
  ],
);

class PlannerApp extends StatelessWidget {
  const PlannerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Planner Tugas Kuliah',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: warnaBenih),
      ),
      routerConfig: router,
    );
  }
}

/// Kerangka dengan NavigationBar dua tab
class KerangkaNavigasi extends StatelessWidget {
  const KerangkaNavigasi({super.key, required this.shell});

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: shell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        onDestinationSelected: (indeks) {
          // Menekan tab yang sama kembali ke halaman awal tab itu.
          shell.goBranch(indeks, initialLocation: indeks == shell.currentIndex);
        },
        destinations: const [
          NavigationDestination(icon: _IkonTugas(), label: 'Tugas'),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart),
            label: 'Statistik',
          ),
        ],
      ),
    );
  }
}

/// Ikon tab Tugas dengan badge jumlah tugas aktif
class _IkonTugas extends StatelessWidget {
  const _IkonTugas();

  @override
  Widget build(BuildContext context) {
    // select: widget ini hanya dibangun ulang saat jumlah aktif berubah.
    final int aktif = context.select((DaftarTugas d) => d.jumlahAktif);

    return Badge.count(
      count: aktif,
      isLabelVisible: aktif > 0,
      child: const Icon(Icons.checklist),
    );
  }
}