import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

class PreviewScreen extends StatelessWidget {
  const PreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.modePreview)),
      body: Center(child: Text(l10n.modePreview)),
    );
  }
}