import 'package:alera_ua/alera_ua_app.dart';
import 'package:alera_ua/common/di/service_locator.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupDependencies();
  runApp(const AleraUaApp());
}
