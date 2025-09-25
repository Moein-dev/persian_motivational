import 'package:chrome_extension/action.dart';
import 'package:chrome_extension/alarms.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:persian_motivational/app.dart';
import 'package:persian_motivational/config/assets/images.dart';
import 'package:persian_motivational/core/services/locator.dart';

Future<void> main() async {
  debugPrint("Hello Motivation");
  await chrome.alarms.create(
    'MyAlarm',
    AlarmCreateInfo(
      periodInMinutes: 1,
    ),
  );

  chrome.alarms.onAlarm.listen((myAlarm) {
    if (myAlarm.name == "MyAlarm") {
      main();
    }
    chrome.action.setIcon(
      SetIconDetails(
        path: AppImages.icon,
      ),
    );
  });
  chrome.alarms.create(
    "MyAlarm",
    AlarmCreateInfo(
      periodInMinutes: 1,
    ),
  );
  WidgetsFlutterBinding.ensureInitialized();
  final runnableApp = _buildRunnableApp(
    isWeb: kIsWeb,
    constraints: const BoxConstraints(
      maxWidth: 360,
      maxHeight: 230,
    ),
    app: const App(),
  );
  await setup();

  runApp(runnableApp);
}

Widget _buildRunnableApp({
  required bool isWeb,
  required BoxConstraints constraints,
  required Widget app,
}) {
  if (!isWeb) {
    return app;
  }
  return Center(
    child: ClipRect(
      child: Container(
        constraints: constraints,
        child: app,
      ),
    ),
  );
}
