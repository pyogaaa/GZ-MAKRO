import 'package:flutter/material.dart';

class CameraLaserLine extends StatefulWidget {
  const CameraLaserLine({super.key});

  @override
  State<CameraLaserLine> createState() => _CameraLaserLineState();
}

class _CameraLaserLineState extends State<CameraLaserLine>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool _isDisposed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: 0.0, end: 1.0)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    if (!_isDisposed) {
      _isDisposed = true;
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    
    // 🎨 1. Membaca tema aktif dari context
    final theme = Theme.of(context);

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Positioned(
          top: screenHeight * _animation.value,
          left: 0,
          right: 0,
          child: child!,
        );
      },
      child: Container(
        height: 4,
        decoration: BoxDecoration(
          // 🎨 2. Otomatis menggunakan warna Primary Toska dari tema global
          color: theme.colorScheme.primary,
          boxShadow: [
            BoxShadow(
              // 🎨 3. Pendaran pendar (glow) mengikuti warna Primary
              color: theme.colorScheme.primary.withOpacity(0.8),
              blurRadius: 15,
              spreadRadius: 3,
            ),
          ],
        ),
      ),
    );
  }
}