import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

class ConfigurationScreen extends StatelessWidget {
  const ConfigurationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navConfiguration)),
      body: const Center(child: Text('Tu będzie kadra, zdjęcia, fonty...')),
    );
  }
}