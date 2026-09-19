import 'package:flutter/material.dart';
import 'app.dart';
import 'core/services/notification_service.dart';
import 'injection_container.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize notifications
  await NotificationService().initialize();

  // Initialize Hive CE and Dependency Injection
  await initDependencies();

  runApp(const NabtiApp());
}
