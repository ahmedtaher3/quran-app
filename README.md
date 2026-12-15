# untitled

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## After a release goes live: turn on the update prompt

The app does not ask the stores whether there is a new version. On launch it
reads `https://ahmedtaher3.github.io/path-to-quran/version.json`
(`lib/core/app_update.dart`) and shows "a new update is available" when
`latest` for its platform is newer than the installed version. Users below
`min` must update.

So once a version is live in a store (App Store: Ready for Sale; Play: rolled
out), and not before:

1. Set `latest` (per platform) in `store/site/version.json` here and commit.
2. Copy that file to the root of the
   [path-to-quran](https://github.com/ahmedtaher3/path-to-quran) repo and push
   it; that repo is the GitHub Pages site the app reads.

Until step 2, users on old versions see no prompt. If the store has not yet
propagated the release, the store page may show the old version for a few
hours.
