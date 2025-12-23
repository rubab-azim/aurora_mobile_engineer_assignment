import 'package:flutter/material.dart';

import 'aurora_application.dart';
import 'core/services/di/injection_container.main.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initServiceLocator();
  runApp(Injector.initWithMultiBlocProvider(const AuroraMobileApplication()));
}
