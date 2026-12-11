// Planner tugas kuliah dengan state management Provider

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'daftar_tugas.dart';
import 'halaman_daftar_tugas.dart';
import 'halaman_form.dart';

// Tema warna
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

final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HalamanDaftarTugas()),
    GoRoute(path: '/tambah', builder: (context, state) => const HalamanForm()),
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
