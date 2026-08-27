import 'package:flutter/material.dart';

import 'font_choice.dart';

class TextStyleConfig {
  const TextStyleConfig({
    required this.fontSizeFraction,
    required this.font,
    required this.color,
    this.lineHeight = 1.25,
    this.align = TextAlign.center,
    this.underlineColor,
    this.shadowColor,
    this.shadowOffset = 0,
  });

  final double fontSizeFraction;
  final FontChoice font;
  final Color color;
  final double lineHeight;
  final TextAlign align;
  final Color? underlineColor;
  final Color? shadowColor;
  final double shadowOffset;

  TextStyleConfig copyWith({
    double? fontSizeFraction,
    FontChoice? font,
    Color? color,
    double? lineHeight,
    TextAlign? align,
    Color? underlineColor,
    Color? shadowColor,
    double? shadowOffset,
  }) {
    return TextStyleConfig(
      fontSizeFraction: fontSizeFraction ?? this.fontSizeFraction,
      font: font ?? this.font,
      color: color ?? this.color,
      lineHeight: lineHeight ?? this.lineHeight,
      align: align ?? this.align,
      underlineColor: underlineColor ?? this.underlineColor,
      shadowColor: shadowColor ?? this.shadowColor,
      shadowOffset: shadowOffset ?? this.shadowOffset,
    );
  }
}