// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'NextChamp';

  @override
  String get showLeaderboard => 'Show Leaderboard';

  @override
  String get viewAchievements => 'View Achievements';

  @override
  String get reviewUpload => 'Review Upload';

  @override
  String get viewPerformances => 'View Performances';

  @override
  String get languagePreference => 'Language Preference';

  @override
  String get resultsMessage => 'Your performance results will appear here.';
}
