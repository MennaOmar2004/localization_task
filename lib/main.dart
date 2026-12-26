import 'package:easy_localization/easy_localization.dart';
import 'package:localization_task/app.dart';
import 'package:material_ui/material_ui.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  runApp(
    EasyLocalization(
      supportedLocales: [Locale('en'), Locale('ar')],
      path: 'assets/translations', // <-- change the path of the translation files 
      fallbackLocale: Locale('en'),
      child: App()
    )
  );
}

