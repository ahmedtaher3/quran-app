import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/l10n/l10n.dart';

/// Update prompts without a backend: a static file on the landing site holds
/// the latest store version and the oldest one still allowed, per platform.
/// Edit it (store/site/version.json) only once a release is live in the store.
// --dart-define=UPDATE_CONFIG_URL=http://localhost:8000/version.json to test
const _configUrl = String.fromEnvironment('UPDATE_CONFIG_URL',
    defaultValue: 'https://ahmedtaher3.github.io/path-to-quran/version.json');
const _playUrl =
    'https://play.google.com/store/apps/details?id=com.tarik.al.quran';
const _appStoreUrl = 'https://apps.apple.com/app/id6826605781';

enum UpdateState { none, optional, required }

/// Numeric compare of dotted versions: "2.10.0" > "2.9.1". Missing parts = 0.
int compareVersions(String a, String b) {
  List<int> parts(String v) =>
      v.split('+').first.split('.').map((p) => int.tryParse(p) ?? 0).toList();
  final x = parts(a), y = parts(b);
  for (var i = 0; i < 3; i++) {
    final d = (i < x.length ? x[i] : 0) - (i < y.length ? y[i] : 0);
    if (d != 0) return d.sign;
  }
  return 0;
}

/// Decides the prompt from version.json's platform entry.
UpdateState updateStateFor(
    {required String current,
    required String latest,
    required String min,
    String? skipped}) {
  if (compareVersions(current, min) < 0) return UpdateState.required;
  if (compareVersions(current, latest) < 0 && skipped != latest) {
    return UpdateState.optional;
  }
  return UpdateState.none;
}

/// Wraps the whole app (MaterialApp.builder): a card for optional updates,
/// a screen that can't be dismissed for required ones.
class UpdateGate extends StatefulWidget {
  final Widget child;
  const UpdateGate({super.key, required this.child});

  @override
  State<UpdateGate> createState() => _UpdateGateState();
}

class _UpdateGateState extends State<UpdateGate> {
  static const _cacheKey = 'update_config', _skipKey = 'update_skipped';
  UpdateState _state = UpdateState.none;
  String _latest = '';

  @override
  void initState() {
    super.initState();
    _check();
  }

  Future<void> _check() async {
    final prefs = await SharedPreferences.getInstance();
    final current = (await PackageInfo.fromPlatform()).version;
    // the last fetched file first, so a required update holds while offline
    _apply(prefs.getString(_cacheKey), current, prefs);
    try {
      final res = await http
          .get(Uri.parse(_configUrl))
          .timeout(const Duration(seconds: 8));
      if (res.statusCode != 200) return;
      await prefs.setString(_cacheKey, res.body);
      _apply(res.body, current, prefs);
    } catch (_) {
      // offline or site down: keep whatever the cache said
    }
  }

  void _apply(String? json, String current, SharedPreferences prefs) {
    if (json == null) return;
    try {
      final c = jsonDecode(json)[Platform.isIOS ? 'ios' : 'android'];
      final latest = '${c['latest']}';
      final state = updateStateFor(
          current: current,
          latest: latest,
          min: '${c['min']}',
          skipped: prefs.getString(_skipKey));
      if (mounted) {
        setState(() {
          _state = state;
          _latest = latest;
        });
      }
    } catch (_) {
      // a malformed file must never block the app
    }
  }

  Future<void> _later() async {
    setState(() => _state = UpdateState.none);
    await (await SharedPreferences.getInstance()).setString(_skipKey, _latest);
  }

  static void _openStore() =>
      launchUrl(Uri.parse(Platform.isIOS ? _appStoreUrl : _playUrl),
          mode: LaunchMode.externalApplication);

  @override
  Widget build(BuildContext context) {
    // one Stack in every state, so the app underneath keeps its navigation
    return Stack(children: [
      widget.child,
      if (_state == UpdateState.optional)
        Positioned(
          left: 16,
          right: 16,
          bottom: 16 + MediaQuery.paddingOf(context).bottom,
          child: _OptionalCard(onUpdate: _openStore, onLater: _later),
        ),
      if (_state == UpdateState.required)
        const Positioned.fill(child: _RequiredScreen(onUpdate: _openStore)),
    ]);
  }
}

class _OptionalCard extends StatelessWidget {
  final VoidCallback onUpdate, onLater;
  const _OptionalCard({required this.onUpdate, required this.onLater});

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return Material(
      color: AppColors.surface,
      elevation: 8,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(18, 16, 10, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(children: [
              const Icon(Icons.system_update_rounded, color: Color(0xFF00695C)),
              const SizedBox(width: 10),
              Expanded(
                child: Text(t.updateAvailableTitle,
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.text)),
              ),
            ]),
            const SizedBox(height: 6),
            Text(t.updateAvailableBody,
                style: TextStyle(color: AppColors.subtle)),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Wrap(children: [
                TextButton(onPressed: onLater, child: Text(t.updateLater)),
                FilledButton(onPressed: onUpdate, child: Text(t.updateNow)),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}

class _RequiredScreen extends StatelessWidget {
  final VoidCallback onUpdate;
  const _RequiredScreen({required this.onUpdate});

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return AnnotatedRegion<SystemUiOverlayStyle>(
        value: AppSettings.instance.isDark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
        child: Material(
          color: AppColors.bg,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.system_update_rounded,
                      size: 72, color: Color(0xFF00695C)),
                  const SizedBox(height: 24),
                  Text(t.updateRequiredTitle,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppColors.text)),
                  const SizedBox(height: 12),
                  Text(t.updateRequiredBody,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: AppColors.subtle)),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: FilledButton(
                        onPressed: onUpdate, child: Text(t.updateNow)),
                  ),
                ],
              ),
            ),
          ),
        ));
  }
}
