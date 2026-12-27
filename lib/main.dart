import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'l10n/app_localizations.dart';
import 'repositories/news_repository.dart';
import 'services/news_service.dart';
import 'viewmodels/news_cubit.dart';
import 'viewmodels/settings_cubit.dart';
import 'views/home_view.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final settings = SettingsCubit(prefs);
  final news = NewsCubit(NewsRepository(NewsService()))
    ..load(lang: settings.state.lang);

  runApp(MultiBlocProvider(
    providers: [
      BlocProvider.value(value: settings),
      BlocProvider.value(value: news),
    ],
    child: const MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  ThemeData _theme(Brightness brightness) => ThemeData(
        colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFFD7263D), brightness: brightness),
      );

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SettingsCubit, Settings>(
      listenWhen: (a, b) => a.lang != b.lang,
      listener: (context, s) => context.read<NewsCubit>().load(lang: s.lang),
      builder: (context, s) => MaterialApp(
        debugShowCheckedModeBanner: false,
        onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
        theme: _theme(Brightness.light),
        darkTheme: _theme(Brightness.dark),
        themeMode: s.dark ? ThemeMode.dark : ThemeMode.light,
        locale: Locale(s.lang),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const HomeView(),
      ),
    );
  }
}
