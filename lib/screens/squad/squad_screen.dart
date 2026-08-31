import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

class SquadScreen extends StatelessWidget {
  const SquadScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.modeSquad)),
      body: Center(child: Text(l10n.modeSquad)),
    );
  }
}

// import 'package:flutter/material.dart';
//
// import '../../composition/match_composition_base.dart';
// import '../../l10n/app_localizations.dart';
// import '../../models/match_type.dart';
//
// class SquadScreen extends StatelessWidget {
//   const SquadScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final l10n = AppLocalizations.of(context)!;
//
//     return Scaffold(
//       appBar: AppBar(title: Text(l10n.modeSquad)),
//       body: Center(
//         child: Padding(
//           padding: const EdgeInsets.all(16),
//           child: MatchCompositionBase(
//             baseSize: const Size(2400, 2400),
//             matchType: MatchType.league,
//           ),
//         ),
//       ),
//     );
//   }
// }