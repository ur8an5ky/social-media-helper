import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// null = użyj języka systemowego telefonu
final localeProvider = StateProvider<Locale?>((ref) => null);