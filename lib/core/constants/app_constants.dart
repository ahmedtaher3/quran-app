class AppConstants {
  /// Quran.com (Quran Foundation) word-by-word audio. Their developer terms
  /// allow commercial apps but not hosting or bundling copies: stream only.
  static const String _wordAudioBase = "https://audio.qurancdn.com/wbw/";

  /// Our data stores "1/001_001_001.mp3"; the CDN has no sura folder.
  static String wordAudioUrl(String path) =>
      _wordAudioBase + path.substring(path.lastIndexOf('/') + 1);
}
