import 'package:flutter/material.dart';

import 'app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Step 2 adds initialization here (ObjectBox + GetIt) before runApp.
  runApp(const KitchenDiaryApp());
}
