import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constants/app_routes.dart' show AppRoutes;
import '../providers/navigation_provider.dart';

class MainNavigationBar extends ConsumerWidget {
  const MainNavigationBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(navigationIndexProvider);
    
    // 🎨 1. MEMBACA TEMA AKTIF (Otomatis mendeteksi tema HP)
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return SizedBox(
      width: MediaQuery.of(context).size.width,
      height: 120,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.bottomCenter,
        children: [
          // 1. 🟢 BACKGROUND NAVBAR
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  // 🎨 2. Bayangan adaptif: redup di terang, pekat di gelap
                  color: Colors.black.withOpacity(isDarkMode ? 0.4 : 0.08),
                  blurRadius: 20,
                  spreadRadius: 2,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: ClipPath(
              clipper: SmoothNotchedClipper(
                notchRadius: 45,
                smoothness: 10,
                cornerRadius: 30,
              ),
              child: Container(
                // 🎨 3. Background otomatis membaca scaffoldBackgroundColor dari tema aktif
                color: theme.scaffoldBackgroundColor,
                height: 80,
                child: Row(
                  children: [
                    // Sisi Kiri (Icon 1 & Icon 2)
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildCustomNavItem(
                            ref: ref,
                            theme: theme, // 👈 Teruskan tema
                            index: 0,
                            currentIndex: selectedIndex,
                            assetPath: 'assets/icons/navbar/home.svg',
                          ),
                          _buildCustomNavItem(
                            ref: ref,
                            theme: theme,
                            index: 1,
                            currentIndex: selectedIndex,
                            assetPath: 'assets/icons/navbar/search.svg',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 80), // Jeda mangkuk
                    // Sisi Kanan (Icon 3 & Icon 4)
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildCustomNavItem(
                            ref: ref,
                            theme: theme,
                            index: 3,
                            currentIndex: selectedIndex,
                            assetPath: 'assets/icons/navbar/notification.svg',
                          ),
                          _buildCustomNavItem(
                            ref: ref,
                            theme: theme,
                            index: 4,
                            currentIndex: selectedIndex,
                            assetPath: 'assets/icons/navbar/account.svg',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // 2. 📸 TOMBOL KAMERA MELAYANG TENGAH
          Positioned(
            bottom: 50,
            left: 0,
            right: 0,
            child: Center(
              child: Material(
                elevation: 8,
                // 🎨 4. Bayangan Tombol mengikuti warna utama (Primary Toska)
                shadowColor: theme.colorScheme.primary.withOpacity(0.4),
                shape: const CircleBorder(),
                // 🎨 5. Tombol kamera otomatis bewarna Primary (Toska)
                color: theme.brightness == Brightness.light
                        ? theme.colorScheme.secondary
                        : theme.colorScheme.secondary,
                child: SizedBox(
                  height: 65,
                  width: 65,
                  child: InkWell(
                    onTap: () => Navigator.pushNamed(context, AppRoutes.camera),
                    customBorder: const CircleBorder(),
                    splashColor: Colors.white.withOpacity(0.3),
                    child: Center(
                      child: SvgPicture.asset(
                        'assets/icons/navbar/camera.svg',
                        height: 32,
                        width: 32,
                        colorFilter: ColorFilter.mode(
                          // 🎨 6. Konten Ikon otomatis disesuaikan (OnPrimary / Kontras di atas toska)
                          theme.colorScheme.onPrimary,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomNavItem({
    required WidgetRef ref,
    required ThemeData theme, // 👈 Parameter Tema baru
    required int index,
    required int currentIndex,
    required String assetPath,
  }) {
    final isSelected = index == currentIndex;

    return GestureDetector(
      onTap: () {
        ref.read(navigationIndexProvider.notifier).state = index;
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        color: Colors.transparent,
        child: SvgPicture.asset(
          assetPath,
          height: 25,
          width: 25,
          colorFilter: ColorFilter.mode(
            // 🎨 7. Jika diklik menyala warna primary, jika tidak menyala warna redup onSurface
            isSelected 
                ? theme.colorScheme.primary 
                : theme.colorScheme.onSurface.withOpacity(0.4),
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}

// =========================================================
// 🟢 CUSTOM CLIPPER: MENGGAMBAR LENGKUNGAN MANGKUK U SEMPURNA
// =========================================================
class SmoothNotchedClipper extends CustomClipper<Path> {
  final double notchRadius;
  final double smoothness;
  final double cornerRadius;

  SmoothNotchedClipper({
    required this.notchRadius,
    required this.smoothness,
    required this.cornerRadius,
  });

  @override
  Path getClip(Size size) {
    final path = Path();
    final halfWidth = size.width / 2;

    path.moveTo(0, cornerRadius);
    path.quadraticBezierTo(0, 0, cornerRadius, 0);

    path.lineTo(halfWidth - notchRadius - smoothness, 0);

    path.cubicTo(
      halfWidth - notchRadius,
      0,
      halfWidth - notchRadius + 10,
      notchRadius,
      halfWidth,
      notchRadius,
    );

    path.cubicTo(
      halfWidth + notchRadius - 10,
      notchRadius,
      halfWidth + notchRadius,
      0,
      halfWidth + notchRadius + smoothness,
      0,
    );

    path.lineTo(size.width - cornerRadius, 0);
    path.quadraticBezierTo(size.width, 0, size.width, cornerRadius);
    path.lineTo(size.width, size.height - cornerRadius);
    path.quadraticBezierTo(
      size.width,
      size.height,
      size.width - cornerRadius,
      size.height,
    );

    path.lineTo(cornerRadius, size.height);
    path.quadraticBezierTo(0, size.height, 0, size.height - cornerRadius);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => true;
}