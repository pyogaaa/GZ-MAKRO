import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/navigation_provider.dart';
import '../../../core/widgets/main_navigation_bar.dart';
import 'widget/dashboard_app_bar.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(navigationIndexProvider);
    final theme = Theme.of(context);

    final List<Widget> pages = [
      const Center(child: Text('Halaman Home')),
      const Center(child: Text('Halaman Cari')),
      const SizedBox.shrink(), // Penahan indeks kamera
      const Center(child: Text('Halaman Notifikasi')),
      const Center(child: Text('Halaman Profil')),
    ];

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      
      // 🚀 Panggil Custom AppBar yang sudah dipisah ke file widget sendiri
      appBar: const DashboardAppBar(), 

      body: IndexedStack(index: selectedIndex, children: pages),
      bottomNavigationBar: const MainNavigationBar(),
    );
  }
}