import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:persian_motivational/config/extensions/extensions.dart';
import 'package:persian_motivational/core/services/locator.dart';
import 'package:persian_motivational/features/main/presentation/bloc/main_bloc.dart';
import 'package:persian_motivational/features/main/presentation/pages/main_page.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => locator<MainBloc>(),
        )
      ],
      child: MaterialApp(
        locale: const Locale('fa'),
        debugShowCheckedModeBanner: false,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [
          Locale('en', ''),
          Locale('fa', ''),
        ],
        onGenerateTitle: (BuildContext context) =>
            context.localizations!.appName,
        title: 'انگیزشی فارسی',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const MainPage(),
      ),
    );
  }
}
