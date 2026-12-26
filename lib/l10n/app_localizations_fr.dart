// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String tafsirGrouped(String keys) {
    return 'Ce verset est expliqué avec les versets $keys.';
  }

  @override
  String get tafsirNone => 'Aucun tafsir disponible pour le moment';

  @override
  String tafsirAyah(int n) {
    return 'Verset $n';
  }

  @override
  String tafsirOf(String name) {
    return 'Tafsir $name';
  }

  @override
  String get tafsirSmaller => 'Texte plus petit';

  @override
  String get tafsirBigger => 'Texte plus grand';

  @override
  String get tafsirLoadFailed =>
      'Impossible de charger le tafsir. Vérifiez votre connexion Internet.';

  @override
  String get tafsirRetry => 'Réessayer';

  @override
  String get tafsirCopy => 'Copier';

  @override
  String get tafsirCopied => 'Copié';

  @override
  String get translationTitle => 'Traduction';

  @override
  String get translationOffline =>
      'La traduction nécessite une connexion Internet la première fois.';

  @override
  String get wordsTitle => 'Mots du verset';

  @override
  String get wordsHint => 'Touchez un mot pour l’écouter et voir son sens';

  @override
  String get wordsSpecial => 'Mot remarquable';

  @override
  String get wordsGotIt => 'Compris';

  @override
  String get wordsClose => 'Fermer';

  @override
  String get wordsMeaning => 'Sens';

  @override
  String get widgetNext => 'Prochaine prière';

  @override
  String get widgetIn => 'dans';

  @override
  String get widgetOpenApp =>
      'Ouvrez l’application pour mettre à jour les horaires de prière';

  @override
  String get widgetPrayerNames => 'Fajr,Dhohr,Asr,Maghrib,Icha';

  @override
  String get appTitle => 'Le Chemin du Coran';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsLanguageDevice => 'Langue de l’appareil';

  @override
  String get audioChannelName => 'Récitation du Coran';

  @override
  String get khatmaTitle => 'Khatm et lecture quotidienne';

  @override
  String get khatmaReminderTitle => 'Votre lecture quotidienne';

  @override
  String khatmaReminderBody(int n) {
    return 'C’est l’heure de votre lecture du Coran : $n pages vous attendent';
  }

  @override
  String get khatmaFinishedTitle =>
      'Félicitations ! Vous avez terminé le Coran';

  @override
  String get khatmaFinishedDua =>
      'Ô Allah, fais-moi miséricorde par le Coran, et fais-en pour moi un guide, une lumière, une direction et une miséricorde';

  @override
  String get khatmaAmeen => 'Amine';

  @override
  String get khatmaCancel => 'Annuler le khatm';

  @override
  String get khatmaCancelConfirm =>
      'Votre progression dans ce khatm sera supprimée. Êtes-vous sûr ?';

  @override
  String get khatmaGoBack => 'Retour';

  @override
  String get khatmaReminderTime => 'Heure du rappel';

  @override
  String get khatmaChangeReminderTime => 'Modifier l’heure du rappel';

  @override
  String get khatmaReminderOff => 'Désactiver le rappel';

  @override
  String khatmaBehind(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pages de retard sur le plan',
      one: '1 page de retard sur le plan',
    );
    return '$_temp0';
  }

  @override
  String khatmaAhead(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pages d’avance sur le plan',
      one: '1 page d’avance sur le plan',
    );
    return '$_temp0';
  }

  @override
  String get khatmaOnTrack => 'Pile dans les temps';

  @override
  String khatmaInDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Khatm en $n jours',
      one: 'Khatm en 1 jour',
    );
    return '$_temp0';
  }

  @override
  String khatmaDayOf(int day, int total) {
    return 'Jour $day sur $total';
  }

  @override
  String khatmaPagesOf(int done, int total) {
    return '$done pages sur $total';
  }

  @override
  String khatmaDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n jours restants',
      one: '1 jour restant',
    );
    return '$_temp0';
  }

  @override
  String get khatmaNextWird => 'Prochaine lecture';

  @override
  String get khatmaTodayWird => 'Lecture du jour';

  @override
  String khatmaPageRange(int from, int to) {
    return 'Pages $from - $to';
  }

  @override
  String get khatmaDoneToday =>
      'Vous avez terminé la lecture du jour, qu’Allah vous bénisse';

  @override
  String get khatmaFrom => 'De';

  @override
  String get khatmaTo => 'À';

  @override
  String khatmaEdgeAyah(String sura, int n) {
    return '$sura • Verset $n';
  }

  @override
  String get khatmaStartReading => 'Commencer la lecture';

  @override
  String get khatmaCompleteWird => 'J’ai terminé la lecture du jour';

  @override
  String get khatmaNoReminder => 'Pas de rappel quotidien';

  @override
  String khatmaReminderAt(String time) {
    return 'Rappel quotidien à $time';
  }

  @override
  String khatmaCompletedCount(int n) {
    return 'Khatms terminés : $n';
  }

  @override
  String get khatmaStartNew => 'Commencer un nouveau khatm';

  @override
  String get khatmaSetupHint =>
      'Choisissez une durée et nous répartirons le Coran en lectures quotidiennes';

  @override
  String khatmaCompletedBefore(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Vous avez déjà terminé le Coran $n fois',
      one: 'Vous avez déjà terminé le Coran une fois',
    );
    return '$_temp0';
  }

  @override
  String khatmaDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n jours',
      one: '1 jour',
    );
    return '$_temp0';
  }

  @override
  String khatmaPagesPerDay(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Environ $n pages par jour',
      one: 'Environ 1 page par jour',
    );
    return '$_temp0';
  }

  @override
  String get khatmaDailyReminder => 'Rappel quotidien';

  @override
  String get khatmaChangeTime => 'Modifier l’heure';

  @override
  String get khatmaStart => 'Commencer le khatm';

  @override
  String get khatmaOpen => 'Libre';

  @override
  String get khatmaOpenTitle => 'Khatm libre';

  @override
  String get khatmaOpenHint =>
      'Lisez à votre rythme, sans date limite ; votre page est gardée';

  @override
  String get khatmaReminderBodyOpen => 'Votre lecture du Coran vous attend';

  @override
  String khatmaFromPage(int n) {
    return 'À partir de la page $n';
  }

  @override
  String get hijriTitle => 'Calendrier hégirien';

  @override
  String get hijriToday => 'Aujourd’hui';

  @override
  String hijriDate(int day, String month, int year) {
    return '$day $month $year H';
  }

  @override
  String hijriGregorianDate(String date) {
    return '$date';
  }

  @override
  String get hijriMonth1 => 'Mouharram';

  @override
  String get hijriMonth2 => 'Safar';

  @override
  String get hijriMonth3 => 'Rabi’ al-Awwal';

  @override
  String get hijriMonth4 => 'Rabi’ ath-Thani';

  @override
  String get hijriMonth5 => 'Joumada al-Oula';

  @override
  String get hijriMonth6 => 'Joumada al-Akhira';

  @override
  String get hijriMonth7 => 'Rajab';

  @override
  String get hijriMonth8 => 'Cha’bane';

  @override
  String get hijriMonth9 => 'Ramadan';

  @override
  String get hijriMonth10 => 'Chawwal';

  @override
  String get hijriMonth11 => 'Dhou al-Qi’da';

  @override
  String get hijriMonth12 => 'Dhou al-Hijja';

  @override
  String get hijriGregorianMonth1 => 'janvier';

  @override
  String get hijriGregorianMonth2 => 'février';

  @override
  String get hijriGregorianMonth3 => 'mars';

  @override
  String get hijriGregorianMonth4 => 'avril';

  @override
  String get hijriGregorianMonth5 => 'mai';

  @override
  String get hijriGregorianMonth6 => 'juin';

  @override
  String get hijriGregorianMonth7 => 'juillet';

  @override
  String get hijriGregorianMonth8 => 'août';

  @override
  String get hijriGregorianMonth9 => 'septembre';

  @override
  String get hijriGregorianMonth10 => 'octobre';

  @override
  String get hijriGregorianMonth11 => 'novembre';

  @override
  String get hijriGregorianMonth12 => 'décembre';

  @override
  String get hijriWeekday1 => 'Lundi';

  @override
  String get hijriWeekday2 => 'Mardi';

  @override
  String get hijriWeekday3 => 'Mercredi';

  @override
  String get hijriWeekday4 => 'Jeudi';

  @override
  String get hijriWeekday5 => 'Vendredi';

  @override
  String get hijriWeekday6 => 'Samedi';

  @override
  String get hijriWeekday7 => 'Dimanche';

  @override
  String get hijriShortSat => 'Sam';

  @override
  String get hijriShortSun => 'Dim';

  @override
  String get hijriShortMon => 'Lun';

  @override
  String get hijriShortTue => 'Mar';

  @override
  String get hijriShortWed => 'Mer';

  @override
  String get hijriShortThu => 'Jeu';

  @override
  String get hijriShortFri => 'Ven';

  @override
  String get hijriOccasionNewYear => 'Nouvel an hégirien';

  @override
  String get hijriOccasionAshura => 'Jour d’Achoura';

  @override
  String get hijriOccasionMawlid => 'Mawlid an-Nabi';

  @override
  String get hijriOccasionIsraMiraj => 'Al-Isra wal-Mi’raj';

  @override
  String get hijriOccasionMidShaban => 'Nuit du milieu de Cha’bane';

  @override
  String get hijriOccasionRamadanStart => 'Premier jour du Ramadan';

  @override
  String get hijriOccasionQadr => 'Laylat al-Qadr (la plus probable)';

  @override
  String get hijriOccasionFitr => 'Aïd al-Fitr';

  @override
  String get hijriOccasionArafah => 'Jour d’Arafat';

  @override
  String get hijriOccasionAdha => 'Aïd al-Adha';

  @override
  String get prayerFajr => 'Fajr';

  @override
  String get prayerSunrise => 'Lever du soleil';

  @override
  String get prayerDhuhr => 'Dhohr';

  @override
  String get prayerAsr => 'Asr';

  @override
  String get prayerMaghrib => 'Maghrib';

  @override
  String get prayerIsha => 'Icha';

  @override
  String get prayerMethodEgyptian => 'Autorité générale égyptienne de géodésie';

  @override
  String get prayerMethodUmmAlQura => 'Umm al-Qura (La Mecque)';

  @override
  String get prayerMethodMwl => 'Ligue islamique mondiale';

  @override
  String get prayerMethodSingapore => 'Singapour, Malaisie, Indonésie';

  @override
  String get prayerMethodKarachi =>
      'Université des sciences islamiques de Karachi';

  @override
  String get prayerMethodDubai => 'Dubaï';

  @override
  String get prayerMethodKuwait => 'Koweït';

  @override
  String get prayerMethodQatar => 'Qatar';

  @override
  String get prayerMethodTurkey => 'Turquie';

  @override
  String get prayerMethodNorthAmerica => 'Amérique du Nord';

  @override
  String get prayerLocationOff =>
      'Les services de localisation sont désactivés. Activez-les dans les réglages de l’appareil';

  @override
  String get prayerLocationPermission =>
      'Nous avons besoin de l’autorisation de localisation pour calculer les horaires de prière et la direction de la qibla';

  @override
  String get prayerLocationFailed =>
      'Impossible de trouver votre position pour le moment. Réessayez';

  @override
  String prayerSoonTitle(String prayer) {
    return '$prayer dans 5 minutes';
  }

  @override
  String get prayerSoonBody => 'Préparez-vous et faites vos ablutions';

  @override
  String prayerNowTitle(String prayer) {
    return 'C’est l’heure de la prière : $prayer';
  }

  @override
  String get prayerNowBody => 'Venez à la prière, venez à la réussite';

  @override
  String get prayerTitle => 'Horaires de prière';

  @override
  String get prayerUpdateLocation => 'Mettre à jour la position';

  @override
  String get prayerTabTimes => 'Horaires';

  @override
  String get prayerTabQibla => 'Qibla';

  @override
  String get prayerLocating => 'Recherche de votre position…';

  @override
  String get prayerTryAgain => 'Réessayer';

  @override
  String get prayerNotifySwitch =>
      'Alerte 5 minutes avant chaque prière et à son début';

  @override
  String get prayerTryNotification => 'Aperçu de la notification';

  @override
  String get prayerCalcMethod => 'Méthode de calcul';

  @override
  String get prayerHanafiAsr => 'Asr selon l’école hanafite';

  @override
  String get prayerQiblaAligned => 'Vous êtes face à la qibla ✓';

  @override
  String get prayerQiblaTurn =>
      'Tournez le téléphone jusqu’à ce que la flèche pointe vers la Kaaba';

  @override
  String prayerNoCompass(String deg) {
    return 'Pas de boussole sur cet appareil. La qibla est à $deg° du nord';
  }

  @override
  String prayerQiblaBearing(String deg) {
    return 'Direction de la qibla : $deg° depuis le nord géographique';
  }

  @override
  String prayerHeading(String deg) {
    return 'Orientation du téléphone : $deg°';
  }

  @override
  String get prayerCalibrate =>
      'Pour plus de précision, éloignez le téléphone des objets métalliques et des aimants, et faites-lui décrire un 8 pour calibrer la boussole';

  @override
  String get prayerDialNorth => 'N';

  @override
  String get prayerDialEast => 'E';

  @override
  String get prayerDialSouth => 'S';

  @override
  String get prayerDialWest => 'O';

  @override
  String prayerNext(String prayer) {
    return 'Prochaine prière : $prayer';
  }

  @override
  String get prayerRowNoLocation =>
      'Indiquez votre position pour les horaires de prière et la qibla';

  @override
  String get prayerRowNoLocationHint =>
      'Touchez ici pour utiliser votre position ou choisir votre ville';

  @override
  String get prayerRowRefresh => 'Mettre à jour la position et les horaires';

  @override
  String get notifChannelDaily => 'Rappels quotidiens';

  @override
  String get notifChannelPrayer => 'Horaires de prière';

  @override
  String get notifChannelDailyAyah => 'Verset du jour';

  @override
  String dailyAyahTitle(String sura, int n) {
    return 'Verset du jour • $sura $n';
  }

  @override
  String audioVerseTitle(String sura, String ayah) {
    return '$sura - Verset $ayah';
  }

  @override
  String audioSuraNumber(String n) {
    return 'Sourate $n';
  }

  @override
  String get audioReciterAlafasy => 'Mishary Alafasy';

  @override
  String get audioReciterAbdulBasitMurattal => 'Abdul Basit (murattal)';

  @override
  String get audioReciterHusary => 'Mahmoud Khalil Al-Husary';

  @override
  String get audioReciterHusaryMujawwad => 'Al-Husary (mujawwad)';

  @override
  String get audioReciterMinshawi => 'Mohamed Siddiq Al-Minshawi';

  @override
  String get audioReciterMinshawiMujawwad => 'Al-Minshawi (mujawwad)';

  @override
  String get audioReciterSudais => 'Abdul Rahman Al-Sudais';

  @override
  String get audioReciterShuraim => 'Saud Al-Shuraim';

  @override
  String get audioReciterMuaiqly => 'Maher Al-Muaiqly';

  @override
  String get audioReciterShatri => 'Abu Bakr Al-Shatri';

  @override
  String get audioReciterAjamy => 'Ahmed Al-Ajmi';

  @override
  String get audioReciterHudhaify => 'Ali Al-Hudhaify';

  @override
  String get audioReciterAyyoub => 'Muhammad Ayyub';

  @override
  String get audioReciterJibreel => 'Muhammad Jibreel';

  @override
  String get audioReciterBasfar => 'Abdullah Basfar';

  @override
  String get audioReciterRifai => 'Hani Ar-Rifai';

  @override
  String get audioReciterHusaryTeacher => 'Al-Husary (enseignant)';

  @override
  String get audioReciterMinshawiKids =>
      'Al-Minshawi (enseignant avec des enfants)';

  @override
  String get audioReciterSowaid => 'Ayman Suwaid (pédagogique)';

  @override
  String get playerDefaultTitle => 'Récitation du verset';

  @override
  String get playerSpeed => 'Vitesse de récitation';

  @override
  String get playerRepeatEach => 'Répéter chaque verset';

  @override
  String playerTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n fois',
      one: 'Une fois',
    );
    return '$_temp0';
  }

  @override
  String get playerLoopRange => 'Répéter tout le passage';

  @override
  String get playerLoopRangeHint =>
      'Recommencer depuis le début une fois terminé';

  @override
  String get playerReciter => 'Récitateur';

  @override
  String get playerDownloadsHint => 'Écouter hors ligne';

  @override
  String get playerPlaySequential => 'Lire à la suite à partir de ce verset';

  @override
  String get playerPrevious => 'Verset précédent';

  @override
  String get playerNext => 'Verset suivant';

  @override
  String get downloadsTitle => 'Téléchargements';

  @override
  String downloadsFailedSura(String sura) {
    return 'Impossible de télécharger $sura. Vérifiez votre connexion Internet.';
  }

  @override
  String get downloadsFailed =>
      'Échec du téléchargement. Vérifiez votre connexion Internet.';

  @override
  String get downloadsDeleteAllTitle => 'Supprimer tous les téléchargements';

  @override
  String downloadsDeleteAllBody(String size) {
    return '$size de fichiers audio seront supprimés.';
  }

  @override
  String get downloadsKeep => 'Annuler';

  @override
  String get downloadsDelete => 'Supprimer';

  @override
  String get downloadsDeleteAll => 'Tout supprimer';

  @override
  String downloadsReciter(String name) {
    return 'Récitateur : $name';
  }

  @override
  String downloadsUsedSpace(String size) {
    return 'Espace utilisé : $size';
  }

  @override
  String get downloadsCancel => 'Annuler';

  @override
  String get downloadsDownload => 'Télécharger';

  @override
  String get downloadsComplete => 'Entièrement téléchargée';

  @override
  String downloadsPartial(String done, String total) {
    return '$done versets sur $total';
  }

  @override
  String downloadsAyahs(String n) {
    return '$n versets';
  }

  @override
  String get downloadsCancelSura => 'Annuler le téléchargement';

  @override
  String get downloadsSuraOffline =>
      'Télécharger la sourate pour l’écouter hors ligne';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get settingsMode => 'Thème';

  @override
  String get settingsThemeSystem => 'Auto';

  @override
  String get settingsThemeLight => 'Clair';

  @override
  String get settingsThemeDark => 'Sombre';

  @override
  String get settingsThemeSepia => 'Sépia';

  @override
  String get settingsQuranFont => 'Police du mushaf';

  @override
  String get settingsWordSpacing => 'Espace entre les mots';

  @override
  String settingsFontSize(String size) {
    return 'Taille du texte : $size';
  }

  @override
  String get settingsFontHafs => 'Hafs';

  @override
  String get settingsFontMajeed => 'Al-Majeed';

  @override
  String get settingsFontNabi => 'Nabi';

  @override
  String loadingPreparing(String percent) {
    return 'Préparation du Coran... $percent %';
  }

  @override
  String get loadingNow => 'Chargement...';

  @override
  String get reciteTitle => 'Réciter de mémoire';

  @override
  String get reciteModeMemory => 'Réciter de mémoire';

  @override
  String get reciteModeTalqeen => 'Talqin (écouter et répéter)';

  @override
  String get reciteTalqeenDesc =>
      'Le récitateur lit le verset, puis l’enfant le répète. En cas d’erreur ou de retard, le verset est rejoué';

  @override
  String get reciteMemoryDesc =>
      'L’enfant récite de mémoire, et chaque mot apparaît dès qu’il est prononcé correctement';

  @override
  String reciteStartFromAyah(int n) {
    return 'Commencer au verset $n';
  }

  @override
  String get reciteHelp => 'Aide';

  @override
  String get reciteHelpDesc =>
      'Si le récitant s’arrête, le mot suivant est prononcé pour qu’il puisse continuer seul';

  @override
  String get reciteReciter => 'Récitateur';

  @override
  String get reciteTalqeenDelayPrompt =>
      'Rejouer le verset si l’enfant n’a pas commencé au bout de :';

  @override
  String get reciteHelpDelayPrompt => 'Après combien de secondes de silence ?';

  @override
  String reciteSeconds(int n) {
    return '$n s';
  }

  @override
  String get reciteLenient => 'Prononciation tolérante';

  @override
  String get reciteLenientDesc =>
      'Pour les enfants ou une prononciation peu claire';

  @override
  String get reciteStart => 'Commencer la récitation';

  @override
  String get reciteSearchHint => 'Rechercher par nom ou numéro de sourate';

  @override
  String get reciteNoSura => 'Aucune sourate de ce nom';

  @override
  String reciteAyahCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n versets',
      one: '1 verset',
    );
    return '$_temp0';
  }

  @override
  String get reciteListenError =>
      'Écoute impossible. Touchez le micro et réessayez';

  @override
  String get reciteSpeechUnavailable =>
      'La reconnaissance vocale n’est pas disponible sur cet appareil';

  @override
  String get reciteFinished => 'Récitation terminée';

  @override
  String reciteAccuracy(int pct) {
    return 'Précision : $pct %';
  }

  @override
  String reciteHelpedWords(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Je vous ai aidé pour $n mots',
      one: 'Je vous ai aidé pour 1 mot',
    );
    return '$_temp0';
  }

  @override
  String get reciteOk => 'Terminé';

  @override
  String get reciteShowText => 'Afficher le texte';

  @override
  String get reciteHideText => 'Masquer le texte';

  @override
  String reciteAyahOf(String n, int total) {
    return 'Verset $n sur $total';
  }

  @override
  String get reciteSkipAyah => 'Passer le verset';

  @override
  String talqeenTitle(String sura) {
    return 'Talqin • $sura';
  }

  @override
  String get talqeenListening => 'Écoute…';

  @override
  String get talqeenChecking => 'Vérification de votre récitation…';

  @override
  String get talqeenCloudUnreachable =>
      'Impossible de joindre le service de reconnaissance vocale';

  @override
  String get talqeenCloudFallback =>
      'Le service en ligne a échoué, reconnaissance sur l’appareil utilisée';

  @override
  String get talqeenFinished => 'Bravo ! Talqin terminé';

  @override
  String get talqeenFirstTry => 'Vous avez lu chaque verset du premier coup';

  @override
  String talqeenRepeats(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'Les versets ont été rejoués $n fois jusqu’à ce que vous les maîtrisiez',
      one:
          'Les versets ont été rejoués une fois jusqu’à ce que vous les maîtrisiez',
    );
    return '$_temp0';
  }

  @override
  String talqeenHeard(String text) {
    return 'Entendu : $text';
  }

  @override
  String talqeenMic(String note) {
    return 'Micro : $note';
  }

  @override
  String get talqeenIdle =>
      'Touchez Commencer pour que le récitateur lise le verset';

  @override
  String get talqeenQari => 'Écoutez le récitateur…';

  @override
  String get talqeenYourTurn => 'À vous ! Lisez le verset';

  @override
  String get talqeenWellDone => 'Bravo !';

  @override
  String get talqeenRetry => 'Réécoutons-le';

  @override
  String get talqeenReplay => 'Rejouer';

  @override
  String get talqeenNext => 'Suivant';

  @override
  String get hifzTitle => 'Mémoriser et réviser';

  @override
  String hifzAdded(int n, String sura) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n versets de $sura ajoutés à la révision',
      one: '1 verset de $sura ajouté à la révision',
    );
    return '$_temp0';
  }

  @override
  String get hifzAdd => 'Ajouter à mémoriser';

  @override
  String get hifzMine => 'Ma mémorisation';

  @override
  String hifzDueToday(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n versets à réviser aujourd’hui',
      one: '1 verset à réviser aujourd’hui',
    );
    return '$_temp0';
  }

  @override
  String get hifzNoneDue => 'Rien à réviser aujourd’hui';

  @override
  String get hifzSrsTip =>
      'La répétition espacée ancre la mémorisation avec moins d’effort';

  @override
  String get hifzAddTip =>
      'Ajoutez une sourate ou un passage pour commencer à mémoriser';

  @override
  String get hifzStartReview => 'Commencer la révision';

  @override
  String get hifzEmpty => 'Vous n’avez encore rien ajouté à mémoriser';

  @override
  String hifzProgress(int count, int total) {
    return '$count versets sur $total';
  }

  @override
  String get hifzRemove => 'Retirer de la mémorisation';

  @override
  String get hifzSearchSura => 'Rechercher une sourate';

  @override
  String hifzRange(int from, int to) {
    return 'Du verset $from au verset $to';
  }

  @override
  String hifzAddCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Ajouter $n versets',
      one: 'Ajouter 1 verset',
    );
    return '$_temp0';
  }

  @override
  String get hifzReviewDone => 'Bravo ! Révision terminée';

  @override
  String hifzReviewSummary(int n, int again) {
    String _temp0 = intl.Intl.pluralLogic(
      again,
      locale: localeName,
      other: 'Versets révisés : $n · répétés : $again',
      zero: 'Versets révisés : $n',
    );
    return '$_temp0';
  }

  @override
  String hifzCounter(int n, int total) {
    return '$n sur $total';
  }

  @override
  String hifzVerseRef(String sura, String n) {
    return '$sura • Verset $n';
  }

  @override
  String get hifzRecallPrompt => 'Récitez le verset de mémoire';

  @override
  String get hifzNextAyahPrompt => 'Quel est le verset suivant ?';

  @override
  String get hifzHint => 'Indice';

  @override
  String get hifzReveal => 'Afficher le verset';

  @override
  String get hifzListen => 'Écouter pour vérifier';

  @override
  String get hifzGradeAgain => 'Oublié';

  @override
  String get hifzGradeHard => 'Difficile';

  @override
  String get hifzGradeGood => 'Bien';

  @override
  String get hifzGradeEasy => 'Facile';

  @override
  String get quizTitle => 'Testez votre mémorisation';

  @override
  String get quizNotEnough =>
      'Pas assez de versets pour un quiz. Choisissez une plage plus large';

  @override
  String get quizIntro =>
      '10 questions : compléter le verset, trouver le verset suivant et identifier la sourate';

  @override
  String quizBest(int n) {
    return 'Meilleur score : $n sur 10';
  }

  @override
  String get quizFromMine => 'Depuis ma mémorisation';

  @override
  String get quizFromMineDesc =>
      'Des questions sur les versets que vous avez mémorisés';

  @override
  String get quizOneSura => 'Une sourate précise';

  @override
  String get quizOneSuraDesc => 'Choisissez une sourate et testez-vous';

  @override
  String get quizJuzAmma => 'Juz’ Amma';

  @override
  String get quizJuzAmmaDesc => 'Les sourates d’An-Naba’ à An-Nas';

  @override
  String get quizWhole => 'Le Coran entier';

  @override
  String get quizWholeDesc => 'Un défi sur tout le mushaf';

  @override
  String get quizCompleteAyah => 'Complétez le verset';

  @override
  String get quizWhichSura => 'De quelle sourate est ce verset ?';

  @override
  String get quizPerfect => 'Excellent ! 🌟';

  @override
  String get quizOver => 'Quiz terminé';

  @override
  String quizScore(int score, int total) {
    return 'Votre score : $score sur $total';
  }

  @override
  String quizRoundTitle(String title, int n, int total) {
    return '$title • $n sur $total';
  }

  @override
  String get quizNextQuestion => 'Question suivante';

  @override
  String get quizResult => 'Résultat';

  @override
  String quizSuraFallback(int n) {
    return 'Sourate $n';
  }

  @override
  String get statsTitle => 'Mes statistiques';

  @override
  String get statsTodayVerses => 'Versets aujourd’hui';

  @override
  String get statsLongest => 'Plus longue série';

  @override
  String statsDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n jours',
      one: '1 jour',
    );
    return '$_temp0';
  }

  @override
  String get statsVersesRead => 'Versets lus';

  @override
  String get statsOfMushaf => 'Du mushaf';

  @override
  String get statsLast7Days => '7 derniers jours';

  @override
  String get statsAchievements => 'Accomplissements';

  @override
  String get statsStreakStart =>
      'Commencez votre série aujourd’hui en lisant un verset';

  @override
  String get statsStreakActive => 'Votre série continue, bravo !';

  @override
  String get statsStreakKeep => 'Lisez aujourd’hui pour garder votre série';

  @override
  String get statsAchFirst => 'Premier pas';

  @override
  String get statsAchFirstHint => 'Lisez votre premier verset';

  @override
  String get statsAchWeek => 'Une semaine d’affilée';

  @override
  String get statsAchWeekHint => '7 jours de suite';

  @override
  String get statsAchMonth => 'Un mois d’affilée';

  @override
  String get statsAchMonthHint => '30 jours de suite';

  @override
  String get statsAchThousand => '1 000 versets';

  @override
  String get statsAchThousandHint => 'Lisez 1 000 versets';

  @override
  String get statsAchAllSuras => 'Toutes les sourates';

  @override
  String get statsAchAllSurasHint => 'Lisez dans chacune des 114 sourates';

  @override
  String get statsAchKhatma => 'Premier khatm';

  @override
  String get statsAchKhatmaHint => 'Terminez un khatm complet';

  @override
  String get homeHijriCalendar => 'Calendrier hégirien';

  @override
  String get homeAppearance => 'Paramètres';

  @override
  String get homeSearchHint => 'Rechercher des sourates et des versets...';

  @override
  String get homeSuraIndex => 'Index des sourates';

  @override
  String homeGregorianDate(String date) {
    return '$date';
  }

  @override
  String homeSuraNumber(int n) {
    return 'Sourate n° $n';
  }

  @override
  String get homeContinueReading => 'Reprendre la lecture';

  @override
  String homeLastReadAyah(int n) {
    return 'Verset $n';
  }

  @override
  String get homeContinue => 'Continuer';

  @override
  String get homeDailyAyahTime => 'Heure de la notification du verset du jour';

  @override
  String homeDailyAyahScheduled(String time) {
    return 'Vous recevrez un verset chaque jour à $time';
  }

  @override
  String get homeDailyAyah => 'Verset du jour';

  @override
  String get homeDailyAyahOff => 'Désactiver la notification quotidienne';

  @override
  String get homeDailyAyahOn => 'Notification quotidienne';

  @override
  String get homeQuickPrayer => 'Prière';

  @override
  String get homeQuickQibla => 'Qibla';

  @override
  String get homeQuickKhatma => 'Khatm';

  @override
  String get homeQuickHifz => 'Mémoriser';

  @override
  String get homeQuickQuiz => 'Quiz';

  @override
  String get homeQuickRecite => 'Réciter';

  @override
  String get homeQuickStats => 'Statistiques';

  @override
  String get homeQuickDownloads => 'Téléchargements';

  @override
  String get homeQuickLibrary => 'Bibliothèque';

  @override
  String get homeQuickAccess => 'Accès rapide';

  @override
  String get homeStartReading => 'Commencer la lecture';

  @override
  String get homeStart => 'Commencer';

  @override
  String get homeQuickHifzRecite => 'Mémoriser et réciter';

  @override
  String get homeKhatmaYours => 'Votre Khatma';

  @override
  String get homeKhatmaContinue => 'Continuer la Khatma';

  @override
  String get homeKhatmaStart => 'Commencer un nouveau khatm';

  @override
  String get homeKhatmaDoneToday => 'Portion du jour terminée ✓';

  @override
  String get homeKhatmaToday => 'Portion du jour';

  @override
  String get homeKhatmaPitch =>
      'Répartissez le Coran sur plusieurs jours avec un rappel quotidien';

  @override
  String homeKhatmaProgress(int start, int end, String percent) {
    return 'Page $start - $end • $percent % du khatm';
  }

  @override
  String get homeMeccan => 'Mecquoise';

  @override
  String get homeMedinan => 'Médinoise';

  @override
  String readerAyahCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count versets',
      one: '1 verset',
    );
    return '$_temp0';
  }

  @override
  String readerSuraAyah(String sura, String aya) {
    return '$sura • Verset $aya';
  }

  @override
  String readerSuraNumber(int n) {
    return 'Sourate $n';
  }

  @override
  String get readerNotice => 'Attention';

  @override
  String get readerStopOrBackground =>
      'Arrêter la récitation ou la poursuivre en arrière-plan ?';

  @override
  String get readerStop => 'Arrêter';

  @override
  String get readerKeepPlaying => 'Continuer';

  @override
  String get readerShowCards => 'Afficher les versets en cartes';

  @override
  String get readerShowFlow => 'Affichage continu comme le mushaf';

  @override
  String get readerSuraAyat => 'Versets de la sourate';

  @override
  String get readerQuranSura => 'Sourate du Coran';

  @override
  String get readerContinuePrompt =>
      'Reprendre la lecture là où vous vous êtes arrêté ?';

  @override
  String get readerYesContinue => 'Oui, reprendre';

  @override
  String get readerStartOver => 'Recommencer';

  @override
  String get readerStopPlayback => 'Arrêter la lecture';

  @override
  String get readerPlayAll => 'Tout lire';

  @override
  String readerMiniTitle(String sura, int aya) {
    return '$sura - Verset $aya';
  }

  @override
  String get readerPrevAyah => 'Verset précédent';

  @override
  String get readerNextAyah => 'Verset suivant';

  @override
  String get readerZoomOut => 'Texte plus petit';

  @override
  String get readerZoomIn => 'Texte plus grand';

  @override
  String get readerSourceMuyassar => 'Tafsir Al-Muyassar';

  @override
  String get readerSourceMukhtasar => 'Al-Mukhtasar fi Tafsir al-Quran';

  @override
  String get readerSourceSaadi => 'Tafsir As-Sa’di';

  @override
  String get readerMeaning => 'Sens';

  @override
  String readerSource(String source) {
    return 'Source : $source';
  }

  @override
  String get readerTranslation => 'Traduction';

  @override
  String get readerReplayWord => 'Réécouter';

  @override
  String get readerAyahTafsir => 'Tafsir du verset';

  @override
  String get bookmarkTitle => 'Signets';

  @override
  String get bookmarkAll => 'Tous';

  @override
  String get bookmarkEmpty => 'Aucun signet pour le moment';

  @override
  String get bookmarkEmptyHint =>
      'Touchez l’icône de signet à côté de n’importe quel verset';

  @override
  String get bookmarkSaved => 'Signet enregistré';

  @override
  String get bookmarkAdd => 'Ajouter un signet';

  @override
  String get bookmarkEdit => 'Modifier le signet';

  @override
  String get bookmarkNoteHint => 'Note (facultatif)';

  @override
  String get bookmarkDelete => 'Supprimer';

  @override
  String get bookmarkSave => 'Enregistrer';

  @override
  String get shareStyleEmerald => 'Émeraude';

  @override
  String get shareStyleNight => 'Nuit';

  @override
  String get shareStylePaper => 'Papier';

  @override
  String get shareStylePattern => 'Ornement';

  @override
  String get shareText => 'Texte';

  @override
  String get shareAsImage => 'Partager en image';

  @override
  String get searchHint => 'Rechercher un mot arabe ou une partie d’un verset…';

  @override
  String get searchScopeText => 'Texte des versets';

  @override
  String get searchScopeTafsir => 'Par thème (tafsir)';

  @override
  String get searchAllSuras => 'Toutes les sourates';

  @override
  String get searchAllJuz => 'Tous les juz’';

  @override
  String searchJuz(int n) {
    return 'Juz’ $n';
  }

  @override
  String get searchTips =>
      'Écrivez en arabe sans voyelles, dans n’importe quel ordre de mots, ou choisissez « Par thème » pour chercher dans le sens des versets';

  @override
  String get searchNoResults => 'Aucun résultat';

  @override
  String get searchSuras => 'Sourates';

  @override
  String get searchCapped =>
      'Affichage des 300 premiers résultats ; affinez votre recherche';

  @override
  String searchHitRef(String sura, int aya, int juz) {
    return '$sura • Verset $aya • Juz’ $juz';
  }

  @override
  String get updateRequiredTitle => 'Mise à jour requise';

  @override
  String get updateRequiredBody =>
      'Cette version n’est plus prise en charge. Veuillez mettre à jour pour continuer.';

  @override
  String get updateAvailableTitle => 'Une nouvelle mise à jour est disponible';

  @override
  String get updateAvailableBody =>
      'Mettez à jour pour profiter des dernières fonctionnalités et corrections.';

  @override
  String get updateNow => 'Mettre à jour';

  @override
  String get updateLater => 'Plus tard';

  @override
  String get audioPlayFailed =>
      'Impossible de lire la récitation. Vérifiez votre connexion Internet ou téléchargez la sourate.';

  @override
  String get audioClipFailed =>
      'Impossible de lire l’audio du mot. Vérifiez votre connexion Internet.';

  @override
  String homeLastReadAyahPage(int n, int page) {
    return 'Verset $n • Page $page';
  }

  @override
  String get prayerSettingsTitle => 'Réglages de la prière';

  @override
  String get prayerAlertsSection => 'Alertes';

  @override
  String get prayerAlertOnTime => 'Alerte à l’entrée de l’heure de prière';

  @override
  String get prayerAlertOnTimeHint =>
      'Les cinq prières ; pas d’alerte au lever du soleil';

  @override
  String get prayerTryAdhan => 'Essayer l’adhan';

  @override
  String get prayerTryAdhanHint =>
      'Une alerte de test arrive dans quelques secondes';

  @override
  String get prayerTryAdhanSent =>
      'Un adhan de test sera joué dans quelques secondes';

  @override
  String get prayerExactOn => 'Alarmes exactes activées';

  @override
  String get prayerExactOnHint => 'L’adhan arrive pile à l’heure';

  @override
  String get prayerExactOff => 'Alarmes exactes désactivées';

  @override
  String get prayerExactOffHint =>
      'L’adhan peut être en retard. Touchez pour activer';

  @override
  String get prayerPerPrayerSection => 'Alerte pour chaque prière';

  @override
  String get prayerCalcSection => 'Calcul';

  @override
  String get prayerAsrTime => 'Heure de l’Asr';

  @override
  String get prayerAsrHanafiHint =>
      'Hanafite (ombre égale à deux fois la longueur)';

  @override
  String get prayerAsrStandardHint => 'Majoritaire (ombre égale à la longueur)';

  @override
  String get prayerAsrStandard => 'Majoritaire';

  @override
  String get prayerAsrHanafi => 'Hanafite';

  @override
  String get prayerAsrStandardShort => 'Asr majoritaire';

  @override
  String get prayerAsrHanafiShort => 'Asr hanafite';

  @override
  String get prayerHijriSection => 'Date hégirienne';

  @override
  String get prayerHijriAdjustHint =>
      'Ajustez d’un ou deux jours selon l’observation du croissant dans votre pays';

  @override
  String get prayerHijriMinusDay => 'Un jour de moins';

  @override
  String get prayerHijriPlusDay => 'Un jour de plus';

  @override
  String get prayerHomeScreenSection => 'Écran d’accueil';

  @override
  String get prayerAddWidget => 'Ajouter le widget des horaires de prière';

  @override
  String get prayerAddWidgetHint =>
      'Prochaine prière et compte à rebours sur votre écran d’accueil';

  @override
  String get prayerLocationSection => 'Position';

  @override
  String get prayerCurrentLocation => 'Votre position actuelle';

  @override
  String get prayerUpdateFromCurrent =>
      'Mettre à jour depuis ma position actuelle';

  @override
  String get prayerPickCity => 'Choisir une ville manuellement';

  @override
  String get prayerMovedTitle => 'Vous semblez être ailleurs';

  @override
  String get prayerMovedBody =>
      'Mettez à jour votre position pour que les horaires de prière et la direction de la qibla soient justes ici.';

  @override
  String get prayerMovedAction => 'Mettre à jour';

  @override
  String get prayerLateTitle => 'L’adhan peut avoir quelques minutes de retard';

  @override
  String get prayerLateBody =>
      'Autorisez « Alarmes et rappels » pour que l’adhan soit joué pile à l’heure.';

  @override
  String get prayerLateAction => 'Activer';

  @override
  String get prayerHide => 'Masquer';

  @override
  String prayerHeroSemantics(
      String prayer, String time, int hours, int minutes) {
    return 'Prochaine prière : $prayer à $time, dans $hours h $minutes min';
  }

  @override
  String get prayerTomorrow => 'Demain';

  @override
  String prayerSince(String prayer, String time) {
    return 'Depuis $prayer à $time';
  }

  @override
  String prayerElapsed(int pct) {
    return '$pct % du temps écoulé';
  }

  @override
  String get prayerAdhanOn => 'Alerte d’adhan activée';

  @override
  String get prayerAdhanOff => 'Alerte d’adhan désactivée';

  @override
  String get prayerRemaining => 'restant';

  @override
  String get prayerSunriseNote =>
      'À titre indicatif, ce n’est pas une heure de prière';

  @override
  String get prayerUpcoming => 'Suivante';

  @override
  String prayerAlertTooltip(String prayer, String mode) {
    return 'Alerte pour $prayer : $mode';
  }

  @override
  String prayerAlertTitle(String prayer) {
    return 'Alerte pour $prayer';
  }

  @override
  String get prayerAlertAllOff =>
      'Les alertes de prière sont désactivées. Activez-les dans les réglages pour que ce choix fonctionne.';

  @override
  String get prayerAlertType => 'Type d’alerte';

  @override
  String get prayerAlertAdhan => 'Adhan';

  @override
  String get prayerAlertNotify => 'Notification';

  @override
  String get prayerAlertOff => 'Désactivée';

  @override
  String get prayerReminderBefore => 'Rappel avant la prière';

  @override
  String get prayerReminderNone => 'Aucun';

  @override
  String prayerMinutesShort(int n) {
    return '$n min';
  }

  @override
  String get prayerReminderOnly =>
      'Vous recevrez uniquement le rappel, sans alerte à l’entrée de l’heure.';

  @override
  String prayerAlertSummaryReminder(String mode, int n) {
    return '$mode · rappel $n min avant';
  }

  @override
  String prayerReminderTitle(int n, String prayer) {
    return '$prayer dans $n minutes';
  }

  @override
  String get prayerIntroTitle => 'Des horaires précis là où vous êtes';

  @override
  String get prayerIntroBody =>
      'Nous utilisons votre position approximative pour calculer les horaires de prière et la direction de la qibla. Votre position reste sur votre appareil et n’est jamais envoyée nulle part.';

  @override
  String get prayerUseMyLocation => 'Utiliser ma position';

  @override
  String get prayerSearchCity => 'Rechercher une ville';

  @override
  String get prayerNoCity => 'Aucune ville de ce nom';

  @override
  String get adhanName => 'Adhan';

  @override
  String get adhanFajr => 'Adhan du Fajr';

  @override
  String get adhanTestTitle => 'Adhan de test';

  @override
  String get adhanTestBody =>
      'Voici comment l’alerte de l’heure de prière vous parviendra';

  @override
  String get notifAdhanChannelDesc =>
      'Alerte à l’entrée de l’heure de chaque prière';

  @override
  String get notifStopAdhan => 'Arrêter l’adhan';

  @override
  String get notifPrayerNotifyChannel => 'Heure de prière (notification)';

  @override
  String get notifPrayerNotifyChannelDesc =>
      'Une notification à sonnerie normale pour les prières réglées sur « Notification »';

  @override
  String get notifReminderChannelDesc =>
      'Un rappel quelques minutes avant l’heure de prière';

  @override
  String get adhanSoundTitle => 'Son de l’adhan';

  @override
  String get adhanSoundAllPrayers => 'Toutes les prières';

  @override
  String get adhanSoundFajrHint =>
      'L’adhan du Fajr contient « La prière est meilleure que le sommeil », vous pouvez donc lui choisir un son à part.';

  @override
  String get adhanSoundAllHint =>
      'Le son de l’adhan à l’entrée de l’heure de chaque prière.';

  @override
  String get adhanSoundOnPhone => 'Sur votre téléphone';

  @override
  String get adhanSoundSame => 'Identique à l’adhan';

  @override
  String get adhanSoundBuiltin => 'Adhan de La Mecque · Abdulmalik al-Mulla';

  @override
  String get adhanSoundBuiltinHint =>
      'Intégré à l\'application, fonctionne hors ligne';

  @override
  String get adhanSoundDefaultTone => 'Sonnerie de notification par défaut';

  @override
  String get adhanSoundDefaultToneHint =>
      'La sonnerie habituelle de votre téléphone';

  @override
  String get adhanSoundFile => 'Un fichier de votre téléphone';

  @override
  String get adhanSoundFileHint => 'Choisissez n’importe quel fichier audio';

  @override
  String get adhanSoundDownloadable => 'Sons à télécharger une seule fois';

  @override
  String get adhanSoundCatalogTip =>
      'Touchez un son pour le télécharger une fois et en faire l’adhan ; ensuite, il fonctionne hors ligne. Le bouton de lecture vous permet d’écouter un extrait d’abord.';

  @override
  String get adhanSoundLoadingList => 'Chargement de la liste des sons…';

  @override
  String get adhanSoundListFailed => 'Impossible de charger la liste des sons';

  @override
  String get adhanSoundListFailedHint =>
      'Vérifiez votre connexion Internet et réessayez';

  @override
  String get retryAction => 'Réessayer';

  @override
  String get adhanSoundComingSoon => 'Voix de muezzins bientôt disponibles';

  @override
  String get adhanSoundComingSoonHint =>
      'Elles apparaîtront ici sans mise à jour de l’application';

  @override
  String get adhanSoundStopSample => 'Arrêter l’extrait';

  @override
  String get adhanSoundPlaySample => 'Écouter un extrait';

  @override
  String adhanSoundPlaySampleOf(String name) {
    return 'Écouter un extrait de $name';
  }

  @override
  String get adhanSoundFajrVersion => 'Version du Fajr';

  @override
  String get adhanSoundSample => 'Extrait';

  @override
  String get adhanSoundLoading => 'Chargement…';

  @override
  String get adhanSoundDownloaded => 'Son téléchargé';

  @override
  String get adhanSoundFailed => 'Une erreur s’est produite, réessayez';

  @override
  String get adhanSoundDenied =>
      'Nous avons besoin de l’autorisation de stockage pour que le téléphone puisse lire le son';

  @override
  String get adhanSoundDownloadStopped =>
      'Le téléchargement s’est arrêté. Vérifiez votre connexion et réessayez';

  @override
  String get adhanSoundTooBig =>
      'Le fichier dépasse 20 Mo, choisissez-en un plus petit';

  @override
  String get adhanSoundPreviewFailed =>
      'Impossible de lire l’extrait. Vérifiez votre connexion et réessayez';

  @override
  String adhanSoundSet(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'fajr': 'C’est maintenant le son de l’adhan du Fajr',
        'other': 'C’est maintenant le son de l’adhan',
      },
    );
    return '$_temp0';
  }

  @override
  String adhanSoundDownloadedSet(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'fajr': 'Téléchargé, c’est maintenant le son de l’adhan du Fajr',
        'other': 'Téléchargé, c’est maintenant le son de l’adhan',
      },
    );
    return '$_temp0';
  }

  @override
  String adhanSoundCopiedSet(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'fajr':
            'Le fichier a été copié dans l’application et c’est maintenant le son de l’adhan du Fajr',
        'other':
            'Le fichier a été copié dans l’application et c’est maintenant le son de l’adhan',
      },
    );
    return '$_temp0';
  }

  @override
  String qiblaAccuracy(String level) {
    return 'Précision de la boussole : $level';
  }

  @override
  String get qiblaAccHigh => 'élevée';

  @override
  String get qiblaAccMedium => 'moyenne';

  @override
  String get qiblaAccLow => 'faible';

  @override
  String get qiblaAccUnknown => 'inconnue';

  @override
  String get qiblaCalibrate => 'Calibrer';

  @override
  String get qiblaLowAccuracy =>
      'La précision de la boussole est faible, la direction peut donc être erronée.';

  @override
  String get qiblaCalibrateTitle => 'Calibrer la boussole';

  @override
  String get qiblaCalibrateTip1 =>
      'Faites décrire un 8 au téléphone dans l’air, 3 à 4 fois.';

  @override
  String get qiblaCalibrateTip2 =>
      'Éloignez-vous des objets métalliques, des aimants et des coques magnétiques.';

  @override
  String get qiblaCalibrateTip3 =>
      'Tenez le téléphone à plat, parallèle au sol, pendant la lecture de la direction.';

  @override
  String get qiblaNoSensor =>
      'Cet appareil n’a pas de capteur de boussole, voici donc d’autres moyens de trouver la direction.';

  @override
  String qiblaToward(String dir) {
    return 'Direction : $dir, depuis le nord géographique';
  }

  @override
  String get qiblaBySun => 'Avec le soleil';

  @override
  String get qiblaRight => 'droite';

  @override
  String get qiblaLeft => 'gauche';

  @override
  String qiblaSunTurn(String dir, int deg) {
    return 'Faites face au soleil, puis tournez à $dir d’environ $deg° pour faire face à la qibla.';
  }

  @override
  String get qiblaSunDown =>
      'Le soleil n’est pas visible pour le moment. Utilisez l’angle en degrés ou le mihrab de la mosquée la plus proche.';

  @override
  String get qiblaAroundYou => 'Autour de vous';

  @override
  String get qiblaMihrab =>
      'Le mihrab de toute mosquée proche indique la qibla.';

  @override
  String get qiblaReading => 'Lecture de la boussole…';

  @override
  String qiblaTurn(String dir, int deg) {
    return 'Tournez à $dir de $deg°';
  }

  @override
  String get qiblaYourHeading => 'Votre orientation';

  @override
  String get qiblaDeclination => 'Déclinaison magnétique';

  @override
  String get qiblaFooter =>
      'La qibla est mesurée depuis le nord géographique. Tenez le téléphone à plat, loin des objets métalliques et des aimants.';

  @override
  String get qiblaDirN => 'nord';

  @override
  String get qiblaDirNE => 'nord-est';

  @override
  String get qiblaDirE => 'est';

  @override
  String get qiblaDirSE => 'sud-est';

  @override
  String get qiblaDirS => 'sud';

  @override
  String get qiblaDirSW => 'sud-ouest';

  @override
  String get qiblaDirW => 'ouest';

  @override
  String get qiblaDirNW => 'nord-ouest';

  @override
  String readerJuzLabel(String n) {
    return 'Juz’ $n';
  }

  @override
  String readerHizbLabel(String n) {
    return 'Hizb $n';
  }

  @override
  String readerHizbQuarter(String n) {
    return '¼ Hizb $n';
  }

  @override
  String readerHizbHalf(String n) {
    return '½ Hizb $n';
  }

  @override
  String readerHizbThreeQuarters(String n) {
    return '¾ Hizb $n';
  }

  @override
  String get readerPrevSura => 'Sourate précédente';

  @override
  String get readerNextSura => 'Sourate suivante';

  @override
  String get readerMore => 'Plus';

  @override
  String get readerFontSize => 'Taille du texte';

  @override
  String readerCancelDownloadPct(String pct) {
    return 'Annuler le téléchargement ($pct %)';
  }

  @override
  String get readerSuraDownloaded => 'Sourate téléchargée';

  @override
  String get readerDownloadSura => 'Télécharger la sourate';

  @override
  String get readerRecitationSettings => 'Réglages de la récitation';

  @override
  String get readerPlayAyah => 'Écouter le verset';

  @override
  String get readerPlayFromAyah => 'Écouter à partir de ce verset';

  @override
  String get readerTafsir => 'Tafsir';

  @override
  String get readerWordMeanings => 'Sens des mots';

  @override
  String get readerShareAyah => 'Partager le verset';

  @override
  String get readerAyahOptions => 'Options du verset';

  @override
  String get readerSajdaMark => 'Prosternation';

  @override
  String get audioAyahLoadFailed =>
      'Impossible de charger le verset. Vérifiez votre connexion Internet ou téléchargez la sourate.';

  @override
  String get prayerAutoLocation => 'Position automatique';

  @override
  String get prayerAutoLocationOn => 'vous suit';

  @override
  String get prayerAutoLocationOff =>
      'Choisissez l’une de vos villes ou ajoutez-en une';

  @override
  String get prayerAddCity => 'Ajouter une ville';

  @override
  String get prayerRemoveCity => 'Retirer la ville';

  @override
  String get readerModeTipTitle => 'Trois façons de lire';

  @override
  String get readerModeTipBody =>
      'Ce bouton permet de choisir entre les cartes de versets, le texte continu et les pages du mushaf imprimé.';

  @override
  String get readerModeTipOk => 'Compris';

  @override
  String get ramadanMode => 'Mode Ramadan';

  @override
  String get ramadanModeAuto => 'Auto';

  @override
  String get ramadanModeOn => 'Activé';

  @override
  String get ramadanModeOff => 'Désactivé';

  @override
  String get ramadanModeHint =>
      'Auto : s’affiche pendant le Ramadan selon la date hégirienne. Activé : pour le prévisualiser à tout moment.';

  @override
  String get ramadanKareem => 'Ramadan Karim';

  @override
  String ramadanTodayDay(String day) {
    return 'Jour $day du Ramadan';
  }

  @override
  String ramadanStartsOn(String date) {
    return 'Début du Ramadan : $date';
  }

  @override
  String get ramadanUntilIftar => 'Avant l’iftar';

  @override
  String get ramadanUntilImsak => 'Avant l’imsak';

  @override
  String get ramadanImsak => 'Imsak';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanIftarDuaTitle => 'Invocation de l’iftar';

  @override
  String get ramadanIftarDuaMeaning =>
      '« La soif est partie, les veines sont humectées et la récompense est acquise, si Allah le veut. » (Abou Dawoud)';

  @override
  String get ramadanKhatmaTitle => 'Terminer le Coran pendant le Ramadan';

  @override
  String ramadanKhatmaPitch(String days, String pages) {
    return '$days jours • $pages pages par jour';
  }

  @override
  String get ramadanKhatmaStart => 'Commencer';

  @override
  String get ramadanImsakiya => 'Calendrier du Ramadan';

  @override
  String ramadanImsakiyaTitle(String year) {
    return 'Calendrier du Ramadan $year H';
  }

  @override
  String get ramadanNoLocation =>
      'Définissez votre position dans l’écran des horaires de prière pour voir les heures de l’imsak et de l’iftar.';

  @override
  String get ramadanOpenPrayer => 'Ouvrir les horaires de prière';

  @override
  String get ramadanDayCol => 'Jour';

  @override
  String get ramadanImsakBefore => 'Imsak avant le Fajr';

  @override
  String get ramadanSuhoorAlert => 'Rappel du suhur';

  @override
  String ramadanSuhoorAlertHint(String m) {
    return '$m minutes avant l’imsak, uniquement pendant le Ramadan';
  }

  @override
  String get ramadanIftarAlert => 'Alerte de l’iftar';

  @override
  String get ramadanIftarAlertHint =>
      'Au Maghrib, uniquement pendant le Ramadan';

  @override
  String get ramadanSuhoorNotifTitle => 'Suhur';

  @override
  String ramadanSuhoorNotifBody(String m) {
    return 'Plus que $m minutes avant l’imsak. Prenez le suhur, car il y a une bénédiction dans le suhur.';
  }

  @override
  String get ramadanIftarNotifTitle => 'C’est l’heure de rompre le jeûne';

  @override
  String get ramadanIftarNotifBody =>
      'La soif est partie, les veines sont humectées et la récompense est acquise, si Allah le veut.';

  @override
  String get backupTitle => 'Sauvegarde';

  @override
  String get backupHint =>
      'Enregistrez vos signets, votre khatm, votre mémorisation, votre position de lecture et vos réglages dans un seul fichier, pour les retrouver sur un nouveau téléphone ou après une réinstallation.';

  @override
  String get backupExport => 'Exporter une sauvegarde';

  @override
  String get backupExportHint =>
      'Enregistrez le fichier dans Fichiers, iCloud Drive ou Google Drive, ou envoyez-le-vous';

  @override
  String get backupRestore => 'Restaurer depuis un fichier';

  @override
  String get backupRestoreHint =>
      'Les données du fichier remplacent vos données actuelles sur ce téléphone';

  @override
  String get backupExportFailed => 'Impossible d’exporter la sauvegarde.';

  @override
  String get backupInvalid =>
      'Ce fichier n’est pas une sauvegarde de cette application.';

  @override
  String get backupTooNew =>
      'Cette sauvegarde a été créée par une version plus récente de l’application. Mettez à jour l’application et réessayez.';

  @override
  String get backupConfirmTitle => 'Restaurer cette sauvegarde ?';

  @override
  String backupConfirmBody(
      DateTime date, int bookmarks, int cards, int days, int settings) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Sauvegarde du $dateString\n\nSignets : $bookmarks\nVersets mémorisés : $cards\nJours de lecture : $days\nRéglages : $settings\n\nElle remplacera vos données actuelles sur ce téléphone. Cette action est irréversible.';
  }

  @override
  String get backupConfirmAction => 'Restaurer';

  @override
  String get backupRestored => 'Vos données ont été restaurées.';

  @override
  String get backupRestoreFailed =>
      'Échec de la restauration ; vos données n’ont pas été modifiées.';

  @override
  String get homeQuickAzkar => 'Adhkar';

  @override
  String get azkarTitle => 'Adhkar';

  @override
  String get azkarMorning => 'Adhkar du matin';

  @override
  String get azkarEvening => 'Adhkar du soir';

  @override
  String get azkarAfterPrayer => 'Après la prière';

  @override
  String get azkarSleep => 'Avant de dormir';

  @override
  String azkarProgress(String done, String total) {
    return '$done sur $total';
  }

  @override
  String azkarRepeat(String count) {
    return 'Répétitions : $count';
  }

  @override
  String get azkarTapHint => 'Touchez un dhikr pour le compter';

  @override
  String get azkarAllDone => 'Terminé. Qu’Allah l’accepte de vous';

  @override
  String get azkarRemindersTitle => 'Rappels des adhkar';

  @override
  String get azkarMorningReminder => 'Rappel des adhkar du matin';

  @override
  String get azkarEveningReminder => 'Rappel des adhkar du soir';

  @override
  String get azkarReminderTime => 'Heure du rappel';

  @override
  String get azkarReminderBody =>
      'C’est l’heure de vos adhkar : quelques minutes avec le rappel d’Allah';

  @override
  String get salawatReminder => 'Rappel de la prière sur le Prophète ﷺ';

  @override
  String get salawatHint =>
      'Un rappel discret au fil de la journée pour prier sur le Prophète ﷺ';

  @override
  String get salawatEvery => 'Toutes les';

  @override
  String salawatMinutes(String n) {
    return '$n min';
  }

  @override
  String get salawatHour => '1 heure';

  @override
  String get salawatTwoHours => '2 heures';

  @override
  String get salawatFrom => 'De';

  @override
  String get salawatTo => 'Jusqu’à';

  @override
  String get salawatSilent => 'Sonner même en mode silencieux';

  @override
  String get salawatSilentHint =>
      'Utilise le volume de l\'alarme : vous l\'entendez même en mode silencieux';

  @override
  String get salawatSilentChannel => 'Salawat (même en silencieux)';

  @override
  String get notifAzkarChannel => 'Rappels des adhkar';

  @override
  String get notifSalawatChannel => 'Prière sur le Prophète ﷺ';

  @override
  String get notifNewsChannel => 'Occasions et actualités';

  @override
  String get readerModeChoose => 'Mode de lecture';

  @override
  String get readerModeCards => 'Cartes de versets';

  @override
  String get readerModeFlow => 'Texte continu';

  @override
  String get readerModeMushaf => 'Pages du mushaf';

  @override
  String get mushafOffline =>
      'Impossible de charger cette page. Les pages du mushaf se téléchargent la première fois puis restent enregistrées. Vérifiez votre connexion et réessayez.';

  @override
  String mushafDownloadAll(String size) {
    return 'Télécharger tout le mushaf ($size)';
  }

  @override
  String mushafDelete(String size) {
    return 'Supprimer le mushaf enregistré ($size)';
  }

  @override
  String get mushafDeleteTitle =>
      'Supprimer les pages du mushaf enregistrées ?';

  @override
  String mushafDeleteBody(String size) {
    return '$size seront supprimés. Les pages se téléchargeront à nouveau au fil de votre lecture.';
  }

  @override
  String a11yAyah(String sura, String n) {
    return '$sura, verset $n';
  }

  @override
  String a11yAyahOptionsFor(String sura, String n) {
    return 'Options pour $sura, verset $n';
  }

  @override
  String get a11yPlay => 'Lire';

  @override
  String get a11yPause => 'Pause';

  @override
  String a11yRemaining(String n) {
    return '$n restant(s)';
  }

  @override
  String get a11yCount => 'compter';

  @override
  String get a11yCorrect => 'Bonne réponse';

  @override
  String get a11yWrong => 'Mauvaise réponse';

  @override
  String reciteSetupTitle(String sura) {
    return 'Réciter $sura';
  }

  @override
  String get reciteHowTitle => 'Comment réciter ?';

  @override
  String get reciteModeMemoryTitle => 'De mémoire';

  @override
  String get reciteModeMemorySub => 'Vous récitez, on suit mot à mot';

  @override
  String get reciteModeTalqeenTitle => 'Après le cheikh';

  @override
  String get reciteModeTalqeenSub => 'Le cheikh récite, vous répétez';

  @override
  String get reciteAyatTitle => 'Versets';

  @override
  String get reciteFromAyah => 'Du verset';

  @override
  String get reciteToAyah => 'Au verset';

  @override
  String get reciteWholeSura => 'Sourate entière';

  @override
  String reciteAyatRange(String from, String to) {
    return 'Versets $from–$to';
  }

  @override
  String get reciteRoundsTitle => 'Combien de fois ?';

  @override
  String reciteRounds(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n fois',
      two: 'Deux fois',
      one: 'Une fois',
    );
    return '$_temp0';
  }

  @override
  String get reciteMoreSettings => 'Autres réglages';

  @override
  String get reciteGo => 'Commencer';

  @override
  String reciteLess(String label) {
    return 'Diminuer : $label';
  }

  @override
  String reciteMore(String label) {
    return 'Augmenter : $label';
  }

  @override
  String get reciteTypeNumber => 'Touchez pour saisir le nombre';

  @override
  String reciteAyahN(String n) {
    return 'Verset $n';
  }

  @override
  String reciteRoundOf(String n, String total) {
    return 'Tour $n sur $total';
  }

  @override
  String get hifzHeroTitle => 'Récitez à voix haute';

  @override
  String get hifzHeroSub =>
      'Choisissez la sourate et les versets, puis commencez';

  @override
  String get firstRunLocationTitle => 'Les horaires de prière chez vous';

  @override
  String get firstRunLocationBody =>
      'Nous avons besoin de votre position pour calculer les horaires de prière et la direction de la qibla dans votre ville. Elle n\'est jamais partagée.';

  @override
  String get firstRunExactTitle => 'L\'adhan à l\'heure exacte';

  @override
  String get firstRunExactBody =>
      'Pour que l\'adhan sonne à la minute près, autorisez « Alarmes et rappels » pour l\'application à la page suivante.';

  @override
  String get firstRunAllow => 'Autoriser';

  @override
  String get firstRunSkip => 'Passer';

  @override
  String get notifPromptTitle => 'Les notifications sont désactivées';

  @override
  String get notifPromptBody =>
      'L\'adhan et les rappels de salawat et d\'azkar ne peuvent pas vous parvenir sans notifications. Activez-les dans les réglages pour les recevoir à l\'heure.';

  @override
  String get notifPromptOpen => 'Ouvrir les réglages';

  @override
  String get notifPromptLater => 'Me le rappeler plus tard';

  @override
  String get notifPromptNever => 'Ne plus me le rappeler';

  @override
  String get readerGoTo => 'Aller à un juz ou une page';

  @override
  String get goToJuzTab => 'Juz';

  @override
  String get goToHizbTab => 'Hizb';

  @override
  String get goToPageTab => 'Page';

  @override
  String get goToPageHint => 'Numéro de page, de 1 à 604';

  @override
  String get goToOpen => 'Ouvrir';

  @override
  String get tafsirDownload =>
      'Télécharger tout le tafsir pour le lire hors ligne';

  @override
  String get tafsirDownloaded => 'Disponible hors ligne';

  @override
  String tafsirDownloading(String pct) {
    return 'Téléchargement $pct % — touchez pour annuler';
  }

  @override
  String get hifzRecite => 'Réciter';

  @override
  String get hifzListeningTap => 'J\'écoute… touchez quand c\'est fini';

  @override
  String hifzHeardScore(String ok, String total) {
    return '$ok mots justes sur $total — la note suggérée est marquée';
  }

  @override
  String get azkarWaking => 'Au réveil';

  @override
  String get azkarHome => 'Sortir et entrer chez soi';

  @override
  String get azkarFood => 'Le repas';

  @override
  String get azkarTravel => 'Le voyage';

  @override
  String get azkarIstikhara => 'L\'istikhara';

  @override
  String get azkarRuqyah => 'La roqya';

  @override
  String get azkarAfterPrayerReminder => 'Rappel des azkar après la prière';

  @override
  String get azkarAfterPrayerReminderHint => 'Dix minutes après chaque adhan';

  @override
  String get azkarAfterPrayerBody =>
      'N\'oubliez pas les azkar d\'après la prière';

  @override
  String get seerahArabicOnly =>
      'La bibliothèque est en arabe pour l\'instant ; les traductions arrivent.';

  @override
  String widgetWird(String from, String to) {
    return 'Portion du jour : pages $from - $to';
  }

  @override
  String get statsWeekGoal => 'Objectif de la semaine';

  @override
  String get statsWeekGoalSet =>
      'Touchez pour fixer le nombre de versets à lire chaque semaine';

  @override
  String statsWeekGoalProgress(String done, String goal) {
    return '$done sur $goal versets ces 7 derniers jours';
  }

  @override
  String get statsGoalOff => 'Aucun objectif';

  @override
  String get statsHifzSettled => 'Versets bien mémorisés';

  @override
  String get statsListening => 'Temps d\'écoute';

  @override
  String statsHoursMinutes(String h, String m) {
    return '$h h $m min';
  }
}
