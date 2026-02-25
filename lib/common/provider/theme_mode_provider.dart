// lib/providers/theme_provider.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// 테마 모드를 관리하는 StateProvider
final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.dark);
