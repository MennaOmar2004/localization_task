
import 'package:easy_localization/easy_localization.dart';
import 'package:localization_task/feature/login/ui/login_screen.dart';
import 'package:material_ui/material_ui.dart';

class App extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      
      localizationsDelegates: [
        ...GlobalMaterialLocalizations.delegates,
        ...context.localizationDelegates
      ],
      supportedLocales: context.supportedLocales,
      locale: context.locale,

      theme: ThemeData(

        fontFamily: "almarai",

        scaffoldBackgroundColor: Colors.brown.shade100,

        appBarTheme: AppBarTheme(
          backgroundColor:  Colors.brown.shade100,
        )
        
      ),
      
      home: LoginScreen(),
    );
  }
}