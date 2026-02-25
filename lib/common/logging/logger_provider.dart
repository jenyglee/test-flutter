import 'package:logging/logging.dart';
import 'package:riverpod/riverpod.dart';

final loggerProvider = Provider.family<Logger, String>((ref, name) {
  return Logger(name);
});
