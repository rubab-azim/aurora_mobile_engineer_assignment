import 'package:aurora_image_app/src/presentation/view/aurora_image_screen.dart';
import 'package:flutter/material.dart';

import 'core/theme/aurora_app_theme.dart';

class AuroraMobileApplication extends StatelessWidget {
  const AuroraMobileApplication({super.key});

  @override
  Widget build(final BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AuroraAppTheme.light(),
      darkTheme: AuroraAppTheme.dark(),
      themeMode: ThemeMode.system,
      home: const AuroraImageScreen(),
    );
  }
}
