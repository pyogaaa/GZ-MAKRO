import 'package:flutter_riverpod/legacy.dart';

// Mencatat halaman aktif (0: Home, 1: Search, 2: Notifications, 3: Profile)
final navigationIndexProvider = StateProvider<int>((ref) => 0);