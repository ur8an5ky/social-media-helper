import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/app_localizations.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final modes = [
      _ModeInfo(label: l10n.modePreview, icon: Icons.campaign, route: '/preview'),
      _ModeInfo(label: l10n.modeSquad, icon: Icons.groups, route: '/squad'),
      _ModeInfo(label: l10n.modeGoal, icon: Icons.sports_soccer, route: '/goal'),
      _ModeInfo(label: l10n.modeScore, icon: Icons.scoreboard, route: '/score'),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(l10n.chooseMode)),
      body: GridView.count(
        padding: const EdgeInsets.all(16),
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        children: modes.map((mode) => _ModeCard(mode: mode)).toList(),
      ),
    );
  }
}

class _ModeCard extends StatelessWidget {
  const _ModeCard({required this.mode});

  final _ModeInfo mode;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.go(mode.route),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(mode.icon, size: 48),
            const SizedBox(height: 12),
            Text(mode.label, style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
      ),
    );
  }
}

class _ModeInfo {
  const _ModeInfo({required this.label, required this.icon, required this.route});

  final String label;
  final IconData icon;
  final String route;
}