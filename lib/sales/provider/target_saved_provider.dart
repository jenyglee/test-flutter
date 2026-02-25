import 'package:flutter_riverpod/flutter_riverpod.dart';

final targetSavedProvider = StateProvider<bool>((ref) => false);
final focusedDayProvider = StateProvider<DateTime>((ref) => DateTime.now());
final toggleProviderMe = StateProvider<String>((ref) => "매출정보");
final currentYearProviderMe = StateProvider<int>((ref) => DateTime.now().year);

final currentYearProvider = StateProvider<int>((ref) => DateTime.now().year);
final currentMonthProvider = StateProvider<int>((ref) => DateTime.now().month);
final salesToggleProvider = StateProvider<int>((ref) => 0);
var currentYear = DateTime.now().year;
