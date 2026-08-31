import 'package:flutter/material.dart';

import '../models/match_type.dart';

Color overlayColorFor(MatchType matchType) {
  return switch (matchType) {
    // MatchType.league => const Color(0x8CFFFFFF), // biały do testu
    MatchType.league => const Color(0x8C2FAC22),
    MatchType.cup => const Color(0x66F1C300),
  };
}

const double blackOverlayOpacity = 0.85;
const String sponsorsFrameAsset = 'assets/images/layers/sponsors_frame.png';

String topBarAssetFor(MatchType matchType) {
  return switch (matchType) {
    MatchType.league => 'assets/images/layers/top_bar_league.png',
    MatchType.cup => 'assets/images/layers/top_bar_cup.png',
  };
}