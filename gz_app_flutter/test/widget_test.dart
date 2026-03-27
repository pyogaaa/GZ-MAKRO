import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gz/app.dart'; // 👈 Sesuaikan dengan letak MyApp kamu
import 'package:gz/features/home/screens/dashboard_screen.dart'; // 👈 Sesuaikan letak Dashboard

void main() {
  testWidgets('Memastikan Dashboard Terbuka Sempurna', (WidgetTester tester) async {
    // 1. Bangun aplikasi di dalam ProviderScope (wajib karena pakai Riverpod)
    await tester.pumpWidget(
      const ProviderScope(
        child: MyApp(),
      ),
    );

    // 2. Beri waktu Flutter merender halaman pertama
    await tester.pumpAndSettle();

    // 3. Verifikasi apakah DashboardScreen berhasil dirender di layar
    expect(find.byType(DashboardScreen), findsOneWidget);
  });
}