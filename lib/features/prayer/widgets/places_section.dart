import 'package:flutter/material.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/features/prayer/prayer_controller.dart';
import 'package:untitled/features/prayer/widgets/location_intro.dart';
import 'package:untitled/features/prayer/widgets/settings_group.dart';
import 'package:untitled/l10n/l10n.dart';

/// Location rows: an "automatic" switch; when it is off, the user's own
/// cities (tap to switch, x to remove) and a search to add more.
class PlacesSection extends StatelessWidget {
  final PrayerController controller;
  const PlacesSection({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final c = controller;
        final s = c.settings!;
        final t = context.l10n;
        final primary = Theme.of(context).colorScheme.primary;
        return SettingsGroup(children: [
          SwitchListTile(
            value: s.auto,
            onChanged: c.locating ? null : c.setAuto,
            secondary: c.locating
                ? const SizedBox(
                    width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2))
                : Icon(Icons.my_location_rounded, color: primary),
            title: Text(t.prayerAutoLocation),
            subtitle: Text(s.auto
                ? '${c.place ?? t.prayerCurrentLocation} · ${t.prayerAutoLocationOn}'
                : t.prayerAutoLocationOff),
          ),
          if (s.auto)
            ListTile(
              leading: Icon(Icons.refresh_rounded, color: primary),
              title: Text(t.prayerUpdateFromCurrent),
              onTap: c.locating ? null : c.locate,
            )
          else ...[
            for (final city in c.saved)
              ListTile(
                leading: Icon(
                    c.isCurrent(city)
                        ? Icons.check_circle_rounded
                        : Icons.location_on_outlined,
                    color: c.isCurrent(city) ? primary : AppColors.subtle),
                title: Text(city.name,
                    style: TextStyle(
                        color: AppColors.text,
                        fontWeight: c.isCurrent(city) ? FontWeight.bold : null)),
                onTap: c.isCurrent(city) ? null : () => c.useCity(city),
                trailing: c.isCurrent(city)
                    ? null
                    : IconButton(
                        tooltip: t.prayerRemoveCity,
                        icon: Icon(Icons.close_rounded, size: 20, color: AppColors.subtle),
                        onPressed: () => c.removeSaved(city),
                      ),
              ),
            ListTile(
              leading: Icon(Icons.add_location_alt_rounded, color: primary),
              title: Text(t.prayerAddCity,
                  style: TextStyle(color: primary, fontWeight: FontWeight.w600)),
              onTap: () async {
                final city = await pickCity(context);
                if (city != null) c.useCity(city);
              },
            ),
          ],
          if (c.error != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: Text(c.error!, style: const TextStyle(color: Color(0xFFB26A00))),
            ),
        ]);
      },
    );
  }
}

/// Same rows in a sheet, opened from the place name on the prayer screen.
Future<void> showPlacesSheet(BuildContext context, PrayerController c) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    backgroundColor: AppColors.bg,
    builder: (ctx) => SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SettingsTitle(ctx.l10n.prayerLocationSection),
            PlacesSection(controller: c),
          ],
        ),
      ),
    ),
  );
}
