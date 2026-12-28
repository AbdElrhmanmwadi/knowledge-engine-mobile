import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import 'app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Dates use the same digits as every other number in the app.
  DateFormat.useNativeDigitsByDefaultFor('ar', false);
  runApp(const ProviderScope(child: KnowledgeEngineApp()));
}
