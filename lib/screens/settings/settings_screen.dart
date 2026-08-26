import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/locale_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final currentLocale = ref.watch(localeProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navSettings)),
      body: ListTile(
        title: Text(l10n.settingsLanguage),
        trailing: DropdownButton<Locale?>(
          value: currentLocale,
          items: const [
            DropdownMenuItem(value: null, child: Text('System')),
            DropdownMenuItem(value: Locale('pl'), child: Text('Polski')),
            DropdownMenuItem(value: Locale('en'), child: Text('English')),
          ],
          onChanged: (locale) => ref.read(localeProvider.notifier).state = locale,
        ),
      ),
    );
  }
}