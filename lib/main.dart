import 'package:flutter/material.dart';
import 'app.dart';
import 'injection_container.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive CE and Dependency Injection
  await initDependencies();

  runApp(const NabtiApp());
}
