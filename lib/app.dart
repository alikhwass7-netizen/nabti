import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/theme/app_theme.dart';
import 'features/my_garden/presentation/bloc/garden_bloc.dart';
import 'features/my_garden/presentation/bloc/garden_event.dart';
import 'features/navigation/presentation/screens/main_navigation_screen.dart';
import 'features/plant_catalog/presentation/bloc/catalog_bloc.dart';
import 'features/plant_catalog/presentation/bloc/catalog_event.dart';
import 'features/settings/presentation/bloc/settings_bloc.dart';
import 'features/settings/presentation/bloc/settings_event.dart';
import 'features/settings/presentation/bloc/settings_state.dart';
import 'injection_container.dart';
import 'l10n/app_localizations.dart';

class NabtiApp extends StatelessWidget {
  const NabtiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<SettingsBloc>(
          create: (_) => sl<SettingsBloc>()..add(const LoadSettingsEvent()),
        ),
        BlocProvider<CatalogBloc>(
          create: (_) => sl<CatalogBloc>()..add(const LoadCatalogEvent()),
        ),
        BlocProvider<GardenBloc>(
          create: (_) => sl<GardenBloc>()..add(const LoadGardenEvent()),
        ),
      ],
      child: BlocBuilder<SettingsBloc, SettingsState>(
        builder: (context, settingsState) {
          final deviceLang =
              WidgetsBinding.instance.platformDispatcher.locale.languageCode;
          final defaultLocale = deviceLang == 'en'
              ? const Locale('en')
              : const Locale('ar');
          final locale = settingsState is SettingsLoadedState
              ? settingsState.locale
              : defaultLocale;
          final themeMode = settingsState is SettingsLoadedState
              ? settingsState.themeMode
              : ThemeMode.system;

          return MaterialApp(
            title: 'نبتي | Nabti',
            debugShowCheckedModeBanner: false,
            locale: locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeMode,
            home: const MainNavigationScreen(),
          );
        },
      ),
    );
  }
}
