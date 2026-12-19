import 'package:flutter/material.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:flutter/services.dart';
import 'package:untitled/features/Koran/data/model/ayah.dart';
import 'package:untitled/features/tafsir/tafsir_source.dart';
import 'package:untitled/features/Koran/presentation/view/widgets/reader_controls.dart' show uiNum;
import 'package:untitled/features/tafsir/ayah_translation.dart';
import 'package:untitled/l10n/l10n.dart';

void showTafsirSheet(BuildContext context, Verse verse) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => DraggableScrollableSheet(
      initialChildSize: 0.75,
      minChildSize: 0.4,
      maxChildSize: 0.95,
      expand: false,
      builder: (_, scroll) => _TafsirSheet(verse: verse, scroll: scroll),
    ),
  );
}

class _TafsirSheet extends StatefulWidget {
  final Verse verse;
  final ScrollController scroll;
  const _TafsirSheet({required this.verse, required this.scroll});

  @override
  State<_TafsirSheet> createState() => _TafsirSheetState();
}

class _TafsirSheetState extends State<_TafsirSheet> {
  int? _source;
  Future<String>? _text;
  double _fontSize = 18;

  @override
  void initState() {
    super.initState();
    TafsirRepo.preferred().then(_select);
  }

  void _select(int id) {
    final v = widget.verse;
    setState(() {
      _source = id;
      _text = id == 0
          ? Future.value(v.tafsir ?? context.l10n.tafsirNone)
          : TafsirRepo.get(id, v.sura, v.ayaNumber ?? 0);
    });
    TafsirRepo.setPreferred(id);
  }

  @override
  Widget build(BuildContext context) {
    final v = widget.verse;
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: ListView(
        controller: widget.scroll,
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          Text(
            v.text,
            textAlign: TextAlign.center,
            textDirection: TextDirection.rtl,
            style: TextStyle(fontFamily: AppSettings.instance.quranFont, fontSize: 24, height: 2.0, color: AppColors.text),
          ),
          AyahTranslation(sura: v.sura, aya: v.ayaNumber ?? 0, detailed: true),
          Text(
            [
              if (v.suraName != null) v.suraName!,
              context.l10n.tafsirAyah(v.ayaNumber ?? 0)
            ].join(" • "),
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.subtle),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                for (final s in tafsirSources)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: 8),
                    child: ChoiceChip(
                      label: Text(s.name),
                      selected: _source == s.id,
                      onSelected: (_) => _select(s.id),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(context.l10n.tafsirOf(_nameOf(_source)),
                  style: TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.heading)),
              const Spacer(),
              IconButton(
                tooltip: context.l10n.tafsirSmaller,
                icon: const Icon(Icons.text_decrease_rounded),
                onPressed: () =>
                    setState(() => _fontSize = (_fontSize - 2).clamp(14, 30)),
              ),
              IconButton(
                tooltip: context.l10n.tafsirBigger,
                icon: const Icon(Icons.text_increase_rounded),
                onPressed: () =>
                    setState(() => _fontSize = (_fontSize + 2).clamp(14, 30)),
              ),
            ],
          ),
          if (_source != null && _source != 0) _OfflineRow(source: _source!),
          FutureBuilder<String>(
            future: _text,
            builder: (context, snap) {
              if (snap.connectionState != ConnectionState.done) {
                return const Padding(
                  padding: EdgeInsets.all(40),
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              if (snap.hasError) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 32),
                  child: Column(
                    children: [
                      Icon(Icons.wifi_off_rounded,
                          size: 48, color: AppColors.subtle),
                      const SizedBox(height: 8),
                      Text(
                        context.l10n.tafsirLoadFailed,
                        textAlign: TextAlign.center,
                      ),
                      TextButton(
                        onPressed: () => _select(_source!),
                        child: Text(context.l10n.tafsirRetry),
                      ),
                    ],
                  ),
                );
              }
              final text = snap.data!;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SelectableText(
                    text,
                    textAlign: TextAlign.justify,
                    textDirection:
                        _src(_source).arabic ? TextDirection.rtl : TextDirection.ltr,
                    style: TextStyle(fontSize: _fontSize, height: 1.9, color: AppColors.text),
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: TextButton.icon(
                      icon: const Icon(Icons.copy_rounded, size: 18),
                      label: Text(context.l10n.tafsirCopy),
                      onPressed: () {
                        Clipboard.setData(ClipboardData(
                            text:
                                "${v.text}\n\n${context.l10n.tafsirOf(_nameOf(_source))}:\n$text"));
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(context.l10n.tafsirCopied)),
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  TafsirSource _src(int? id) => tafsirSources
      .firstWhere((s) => s.id == id, orElse: () => tafsirSources.first);
  String _nameOf(int? id) => _src(id).name;
}

/// "Download the whole tafsir" for the chosen source, its progress (tap to
/// cancel), or "available offline" once every ayah is on the device.
class _OfflineRow extends StatefulWidget {
  final int source;
  const _OfflineRow({required this.source});

  @override
  State<_OfflineRow> createState() => _OfflineRowState();
}

class _OfflineRowState extends State<_OfflineRow> {
  bool? _complete;

  @override
  void initState() {
    super.initState();
    _check();
  }

  @override
  void didUpdateWidget(_OfflineRow old) {
    super.didUpdateWidget(old);
    if (old.source != widget.source) _check();
  }

  Future<void> _check() async {
    final done = await TafsirRepo.isComplete(widget.source);
    if (mounted) setState(() => _complete = done);
  }

  Future<void> _download() async {
    try {
      await TafsirRepo.downloadAll(widget.source);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(context.l10n.downloadsFailed)));
      }
    }
    _check();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: TafsirRepo.download,
      builder: (context, d, _) {
        if (d != null && d.source == widget.source) {
          return TextButton.icon(
            onPressed: TafsirRepo.cancelDownload,
            icon: SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                    value: d.value, strokeWidth: 2.5)),
            label: Text(context.l10n
                .tafsirDownloading(uiNum((d.value * 100).round()))),
          );
        }
        if (_complete == null) return const SizedBox.shrink();
        if (_complete!) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(children: [
              Icon(Icons.offline_pin_rounded, color: AppColors.heading, size: 18),
              const SizedBox(width: 6),
              Text(context.l10n.tafsirDownloaded,
                  style: TextStyle(color: AppColors.subtle)),
            ]),
          );
        }
        return TextButton.icon(
          // one download at a time
          onPressed: d == null ? _download : null,
          icon: const Icon(Icons.download_for_offline_rounded),
          label: Text(context.l10n.tafsirDownload),
        );
      },
    );
  }
}
