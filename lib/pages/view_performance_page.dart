import 'package:flutter/material.dart';
import 'l10n/app_localizations.dart';

class ViewPerformancePage extends StatelessWidget {
  final void Function(Locale) onLocaleChange;
  const ViewPerformancePage({super.key, required this.onLocaleChange});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(t.viewPerformances)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => _showLanguageDialog(context),
              child: Text(t.languagePreference),
            ),
            const SizedBox(height: 20),
            Text(
              t.resultsMessage,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () async {
                // 🔥 Get current app language
                String userLang =
                    Localizations.localeOf(context).languageCode; // "en" / "hi"

                // 🔥 Call AI/Backend with selected language
                final result = await MyAIService.getPerformanceResults(userLang);

                // For demo: show result in Snackbar
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("AI Result: $result")),
                );
              },
              child: Text("Fetch AI Results"),
            ),
          ],
        ),
      ),
    );
  }

  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Choose Language"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text("English"),
              onTap: () {
                onLocaleChange(const Locale('en'));
                _sendLangToBackend("en"); // 🔥 send immediately
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: const Text("हिन्दी"),
              onTap: () {
                onLocaleChange(const Locale('hi'));
                _sendLangToBackend("hi"); // 🔥 send immediately
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  // 🔑 Helper: Send selected language to backend
  void _sendLangToBackend(String lang) async {
    await MyAIService.saveUserLanguagePreference(lang);
  }
}

// Mock Service (replace with your real API/Firestore logic)
class MyAIService {
  static Future<String> getPerformanceResults(String lang) async {
    // here call your AI/Firestore with language = lang
    return "Performance results in $lang";
  }

  static Future<void> saveUserLanguagePreference(String lang) async {
    // save to Firestore or API
    debugPrint("Saved language: $lang");
  }
}
