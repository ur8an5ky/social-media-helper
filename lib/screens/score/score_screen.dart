import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

class ScoreScreen extends StatelessWidget {
  const ScoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.modeScore)),
      body: Center(child: Text(l10n.modeScore)),
    );
  }
}