import 'package:flutter/widgets.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:just_audio/just_audio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled/core/app_nav.dart';
import 'package:untitled/features/audio/quran_player.dart';

const reviewMinAge = Duration(days: 7);

/// Ask for a store rating once, only after a week of use and right after
/// the user read a sura to its end.
bool shouldAskForReview({
  required DateTime now,
  required DateTime? firstLaunch,
  required bool alreadyAsked,
  required bool finishedSura,
}) =>
    !alreadyAsked &&
    finishedSura &&
    firstLaunch != null &&
    now.difference(firstLaunch) >= reviewMinAge;

class ReviewPrompt {
  static const _firstKey = 'first_launch', _askedKey = 'review_asked';
  static bool _pending = false;

  /// Called on start; existing users start their week from this update.
  static Future<void> recordFirstLaunch() async {
    final p = await SharedPreferences.getInstance();
    if (!p.containsKey(_firstKey)) {
      await p.setInt(_firstKey, DateTime.now().millisecondsSinceEpoch);
    }
  }

  /// The reader (or the recitation) reached the last ayah of a sura.
  static Future<void> suraFinished() async {
    if (_pending) return;
    _pending = true;
    try {
      final p = await SharedPreferences.getInstance();
      final first = p.getInt(_firstKey);
      if (!shouldAskForReview(
        now: DateTime.now(),
        firstLaunch:
            first == null ? null : DateTime.fromMillisecondsSinceEpoch(first),
        alreadyAsked: p.getBool(_askedKey) ?? false,
        finishedSura: true,
      )) {
        return;
      }
      // let the recitation of the last ayah finish, then a short pause
      final player = QuranPlayer.instance.player;
      await player.playerStateStream
          .firstWhere(_idle)
          .timeout(const Duration(minutes: 20));
      await Future.delayed(const Duration(seconds: 3));
      if (!_idle(player.playerState) || _popupOpen()) return; // next sura
      final review = InAppReview.instance;
      if (!await review.isAvailable()) return;
      await p.setBool(_askedKey, true);
      await review.requestReview();
    } catch (_) {
      // timed out or no store on this device: try again after another sura
    } finally {
      _pending = false;
    }
  }

  static bool _idle(PlayerState s) =>
      !s.playing || s.processingState == ProcessingState.completed;

  /// A dialog or bottom sheet is up.
  static bool _popupOpen() {
    Route? top;
    // ponytail: popUntil with an always-true predicate pops nothing; it is
    // the only public way to see the top route without a NavigatorObserver
    appNavigatorKey.currentState?.popUntil((r) {
      top = r;
      return true;
    });
    return top is PopupRoute;
  }
}
