import 'package:adhan/adhan.dart';
import 'package:flutter/material.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/features/prayer/adhan_prefs.dart';
import 'package:untitled/features/prayer/prayer_controller.dart';
import 'package:untitled/features/prayer/prayer_service.dart';
import 'package:untitled/l10n/l10n.dart';

/// Alert settings for one prayer: adhan / notification / off, and an
/// optional reminder before it. Saving replans the alarms.
Future<void> showPrayerAlertSheet(
    BuildContext context, PrayerController c, Prayer prayer) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    backgroundColor: AppColors.surface,
    builder: (_) => _AlertSheet(controller: c, prayer: prayer),
  );
}

class _AlertSheet extends StatefulWidget {
  final PrayerController controller;
  final Prayer prayer;
  const _AlertSheet({required this.controller, required this.prayer});

  @override
  State<_AlertSheet> createState() => _AlertSheetState();
}

class _AlertSheetState extends State<_AlertSheet> {
  late PrayerAlert _a = widget.controller.alertFor(widget.prayer);

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final allOff = !(c.settings?.notify ?? false);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.l10n.prayerAlertTitle(prayerNames[widget.prayer]!),
                style: TextStyle(
                    fontSize: 19, fontWeight: FontWeight.bold, color: AppColors.text)),
            if (allOff) ...[
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                    color: AppColors.amberSoft, borderRadius: BorderRadius.circular(12)),
                child: Text(context.l10n.prayerAlertAllOff,
                    style: TextStyle(fontSize: 13, color: AppColors.text)),
              ),
            ],
            const SizedBox(height: 16),
            Text(context.l10n.prayerAlertType, style: TextStyle(fontSize: 13, color: AppColors.subtle)),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: SegmentedButton<AlertMode>(
                showSelectedIcon: false,
                segments: [
                  ButtonSegment(
                      value: AlertMode.adhan,
                      icon: const Icon(Icons.notifications_active_rounded),
                      label: Text(AlertMode.adhan.label)),
                  ButtonSegment(
                      value: AlertMode.notify,
                      icon: const Icon(Icons.notifications_none_rounded),
                      label: Text(AlertMode.notify.label)),
                  ButtonSegment(
                      value: AlertMode.off,
                      icon: const Icon(Icons.notifications_off_outlined),
                      label: Text(AlertMode.off.label)),
                ],
                selected: {_a.mode},
                onSelectionChanged: (v) => setState(() => _a = _a.copyWith(mode: v.first)),
              ),
            ),
            const SizedBox(height: 18),
            Text(context.l10n.prayerReminderBefore, style: TextStyle(fontSize: 13, color: AppColors.subtle)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final m in AdhanPrefs.reminderOptions)
                  ChoiceChip(
                    label: Text(m == 0
                        ? context.l10n.prayerReminderNone
                        : context.l10n.prayerMinutesShort(m)),
                    selected: _a.reminderMinutes == m,
                    onSelected: (_) =>
                        setState(() => _a = _a.copyWith(reminderMinutes: m)),
                  ),
              ],
            ),
            if (_a.mode == AlertMode.off && _a.reminderMinutes > 0) ...[
              const SizedBox(height: 10),
              Text(context.l10n.prayerReminderOnly,
                  style: TextStyle(fontSize: 12.5, color: AppColors.subtle)),
            ],
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  c.setAlert(widget.prayer, _a);
                  Navigator.pop(context);
                },
                style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14)),
                child: Text(context.l10n.bookmarkSave),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
