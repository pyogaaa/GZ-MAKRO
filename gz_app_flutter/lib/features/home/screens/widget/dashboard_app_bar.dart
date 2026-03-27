import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DashboardAppBar extends StatelessWidget implements PreferredSizeWidget {
  const DashboardAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      automaticallyImplyLeading: false,
      toolbarHeight: 90,
      title: Padding(
        padding: const EdgeInsets.only(top: 10.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // 🏷️ Sisi Kiri: Logo dan Teks
            Row(
              children: [
                SvgPicture.asset(
                  'assets/icons/light.svg',
                  width: 28,
                  height: 28,
                  colorFilter: ColorFilter.mode(
                    theme.brightness == Brightness.light
                        ? theme.colorScheme.primary
                        : theme.colorScheme.primary.withOpacity(0.5),
                    BlendMode.srcIn,
                  ),
                ),
                const SizedBox(width: 8),
                Image.asset('assets/images/GZ.png', width: 60, height: 60),
              ],
            ),

            // 🏷️ Sisi Kanan: Status Timbangan
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: theme.brightness == Brightness.light
                        ? theme.colorScheme.secondary
                        : theme.colorScheme.secondary,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                children: [
                  Text(
                    'Timbangan Digital',
                    style: TextStyle(
                      fontFamily: 'SofiaPro',
                      color: theme.brightness == Brightness.light
                        ? theme.colorScheme.surface
                        : theme.colorScheme.surface,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    Icons.bluetooth_connected_outlined,
                    color: theme.colorScheme.primary,
                    size: 25,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(90); // Mengatur tinggi AppBar
}