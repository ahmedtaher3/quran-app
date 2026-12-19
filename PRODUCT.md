# Product — Path to Quran / طريق القرآن

Inferred from store/listing.md and the owner's requests on 2026-11-28; confirm or correct.

## What it is
A free Quran companion for Android and iOS: the full Uthmani mushaf, tap any word to hear it
and see its meaning, recite from memory by voice with word-by-word mistake detection
(tasmee'), talqeen, spaced-repetition hifz, khatma plans, prayer times with alerts and a
home-screen widget, Qibla, Hijri calendar. Approved meaning translations under each ayah for
English, Indonesian and Malay users.

## Promise
No account, no ads, no profiling. Reading, hifz and settings stay on the device. What does
leave it, and why (keep this list true; updated 2026-12-18):
- Meta SDK (since 2.2.1): counts installs/opens from our app ads. No advertising ID, no
  event metadata.
- Firebase: crash reports (Crashlytics) and console push messages (Messaging).
- AI features, through our own Cloudflare Worker (no keys in the app): recitation audio for
  cloud speech-to-text (OpenAI) and questions to the AI helpers (Anthropic). Only when the
  user uses those features; cloud STT can be switched off from the Worker.
Anything new on this list is a product decision, not a code detail.

## Audience
Muslims of all ages who read and memorize Quran daily. First campaigns: Egypt and the Gulf
(Arabic), then Indonesia and Malaysia. They arrive from Facebook/Instagram ads on a phone.

## Languages
ar (default, RTL), en, fr, id, ms, tr, ur (RTL), bn. Quran text is always Arabic; the seerah
library is Arabic-only for now (non-Arabic users see a note).

## Surfaces
- App (Flutter): reading, recitation, prayer.
- Landing page: store/site, published at ahmedtaher3.github.io/path-to-quran. Job: make the
  offer clear in seconds and send the visitor to the right store.

## Tone
Reverent but alive. Not a generic "Islamic app" (navy, gold, mosque silhouettes). Honest:
no invented ratings, download counts or reviews.
