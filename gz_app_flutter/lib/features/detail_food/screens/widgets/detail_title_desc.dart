import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/food_detail_provider.dart';

class DetailTitleDesc extends ConsumerWidget {
  const DetailTitleDesc({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final foodData = ref.watch(foodDetailStateProvider);

    return foodData.when(
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
      data: (data) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            data.title,
            style: TextStyle(
              fontFamily: 'SofiaPro',
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: theme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8),

          LayoutBuilder(
            builder: (context, constraints) {
              // 🎨 Menggunakan warna pilihanmu kaku murni
              final textStyle = TextStyle(
                fontFamily: 'SofiaPro',
                fontSize: 16,
                height: 1.5,
                color: theme.colorScheme.onSurface.withOpacity(0.7),
                fontWeight: FontWeight.w400,
              );

              final textPainter = TextPainter(
                text: TextSpan(text: data.description, style: textStyle),
                maxLines: 2, // Batasi 2 baris kaku
                textDirection: TextDirection.ltr,
              )..layout(maxWidth: constraints.maxWidth);

              if (textPainter.didExceedMaxLines) {
                final position = textPainter.getPositionForOffset(
                  Offset(constraints.maxWidth, textPainter.height),
                );
                
                // 🧠 Kurangi 30 karakter agar tulisan "Lihat Semua" selalu muat di kanan pojok
                final endOffset = position.offset - 30; 
                final truncatedText = data.description.substring(
                  0, endOffset.clamp(0, data.description.length),
                ).trim();

                return RichText(
                  text: TextSpan(
                    style: textStyle,
                    children: [
                      TextSpan(text: '$truncatedText... '),
                      TextSpan(
                        text: 'Lihat Semua',
                        style: TextStyle(
                          fontFamily: 'SofiaPro',
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: theme.colorScheme.secondary, // Warna pembeda tombol karsa
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            print("Buka deskripsi penuh!");
                          },
                      ),
                    ],
                  ),
                );
              } else {
                return Text(data.description, style: textStyle);
              }
            },
          ),
        ],
      ),
    );
  }
}