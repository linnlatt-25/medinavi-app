import 'package:flutter/material.dart';
import 'package:medinavi_mac/l10n/app_localizations.dart';
import 'package:medinavi_mac/main.dart';

class LanguageOption {
  final Locale locale;
  final String code;
  final String flag;
  final String title;

  const LanguageOption({
    required this.locale,
    required this.code,
    required this.flag,
    required this.title,
  });
}

const List<LanguageOption> _languageOptions = [
  LanguageOption(
    locale: Locale('en'),
    code: 'EN',
    flag: '\u{1F1FA}\u{1F1F8}', // US flag
    title: 'English',
  ),
  LanguageOption(
    locale: Locale('ja'),
    code: 'JA',
    flag: '\u{1F1EF}\u{1F1F5}', // Japan flag
    title: '日本語',
  ),
  LanguageOption(
    locale: Locale('zh'),
    code: 'ZH',
    flag: '\u{1F1E8}\u{1F1F3}', // China flag
    title: '中文',
  ),
];

LanguageOption _optionForLocale(Locale locale) {
  return _languageOptions.firstWhere(
    (option) => option.locale.languageCode == locale.languageCode,
    orElse: () => _languageOptions.first,
  );
}

class LanguageBadge extends StatelessWidget {
  final LanguageOption option;

  const LanguageBadge({
    super.key,
    required this.option,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF2E7D32),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            option.flag,
            style: const TextStyle(fontSize: 16),
          ),
          const SizedBox(width: 6),
          Text(
            option.code,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

Widget buildCurrentLanguageBadge(BuildContext context) {
  final option = _optionForLocale(Localizations.localeOf(context));
  return LanguageBadge(option: option);
}

void languageSelection(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text(AppLocalizations.of(context)!.chooseLanguage),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: _languageOptions.map((option) {
            return ListTile(
              leading: LanguageBadge(option: option),
              title: Text(option.title),
              onTap: () {
                Navigator.pop(context);
                MyApp.setLocale(context, option.locale);
                final l10n =
                    lookupAppLocalizations(option.locale);
                _showSnackBar(
                  context,
                  l10n.languageSelectedMessage(
                      option.title),
                );
              },
            );
          }).toList(),
        ),
      );
    },
  );
}

void _showSnackBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Center(
        child: Text(
          message,
          style: const TextStyle(
            color: Colors.white,
          ),
        ),
      ),
      backgroundColor: const Color(0xFF2F2F2F),
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 12,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
    ),
  );
}
