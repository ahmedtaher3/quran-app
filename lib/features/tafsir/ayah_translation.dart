import 'package:flutter/material.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/features/tafsir/translation_source.dart';
import 'package:untitled/l10n/l10n.dart';

/// The ayah's meaning in the UI language, under the Arabic. Renders nothing
/// in Arabic UI. [detailed] adds the translator's name and an offline note.
class AyahTranslation extends StatelessWidget {
  final int sura, aya;
  final bool detailed;
  const AyahTranslation(
      {super.key, required this.sura, required this.aya, this.detailed = false});

  @override
  Widget build(BuildContext context) {
    if (AppSettings.instance.isArabic) return const SizedBox.shrink();
    return FutureBuilder<List<String>?>(
      future: TranslationRepo.sura(sura),
      builder: (context, snap) {
        final list = snap.data;
        if (snap.hasError && detailed) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(context.l10n.translationOffline,
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.subtle)),
          );
        }
        if (list == null || aya < 1 || aya > list.length) {
          return const SizedBox.shrink();
        }
        return Padding(
          padding: const EdgeInsets.only(top: 14),
          child: Column(children: [
            Text(list[aya - 1],
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: detailed ? 17 : 15,
                    height: 1.6,
                    color: detailed ? AppColors.text : AppColors.subtle)),
            if (detailed) ...[
              const SizedBox(height: 4),
              Text(TranslationRepo.name ?? '',
                  style: TextStyle(fontSize: 12, color: AppColors.subtle)),
            ],
          ]),
        );
      },
    );
  }
}
