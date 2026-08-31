import 'package:flutter/material.dart';

import '../models/match_type.dart';
import 'match_layer_assets.dart';

class MatchCompositionBase extends StatelessWidget {
  const MatchCompositionBase({
    super.key,
    required this.baseSize,
    required this.matchType,
    this.backgroundImage,
    this.child,
  });

  final Size baseSize;
  final MatchType matchType;
  final ImageProvider? backgroundImage;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: baseSize.width / baseSize.height,
      child: ClipRect(
        child: Stack(
          fit: StackFit.expand,
          children: [
            // I. background
            backgroundImage != null
                ? Image(image: backgroundImage!, fit: BoxFit.cover)
                : Container(color: Colors.grey.shade800),

            // II. league/cup color
            Container(color: overlayColorFor(matchType)),

            // III. black
            Container(color: Colors.black.withValues(alpha: blackOverlayOpacity)),

            // IV. sponsors
            Image.asset(sponsorsFrameAsset, fit: BoxFit.fill),

            // V. Top bar
            Image.asset(topBarAssetFor(matchType), fit: BoxFit.fill),

            ?child,
          ],
        ),
      ),
    );
  }
}