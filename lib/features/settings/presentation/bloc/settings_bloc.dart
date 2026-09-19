import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/app_settings_entity.dart';
import '../../domain/usecases/get_settings_usecase.dart';
import '../../domain/usecases/update_locale_usecase.dart';
import '../../domain/usecases/update_theme_mode_usecase.dart';
import 'settings_event.dart';
import 'settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  final GetSettingsUseCase getSettingsUseCase;
  final UpdateLocaleUseCase updateLocaleUseCase;
  final UpdateThemeModeUseCase updateThemeModeUseCase;

  SettingsBloc({
    required this.getSettingsUseCase,
    required this.updateLocaleUseCase,
    required this.updateThemeModeUseCase,
  }) : super(const SettingsInitialState()) {
    on<LoadSettingsEvent>(_onLoadSettings);
    on<ChangeLocaleEvent>(_onChangeLocale);
    on<ChangeThemeModeEvent>(_onChangeThemeMode);
  }

  Future<void> _onLoadSettings(
    LoadSettingsEvent event,
    Emitter<SettingsState> emit,
  ) async {
    final result = await getSettingsUseCase();
    result.fold(
      (Failure failure) {
        final deviceLang =
            WidgetsBinding.instance.platformDispatcher.locale.languageCode;
        final defaultLocale = deviceLang == 'en'
            ? const Locale('en')
            : const Locale('ar');
        emit(
          SettingsLoadedState(
            locale: defaultLocale,
            themeMode: ThemeMode.system,
          ),
        );
      },
      (AppSettingsEntity settings) => emit(
        SettingsLoadedState(
          locale: settings.locale,
          themeMode: settings.themeMode,
        ),
      ),
    );
  }

  Future<void> _onChangeLocale(
    ChangeLocaleEvent event,
    Emitter<SettingsState> emit,
  ) async {
    final currentState = state;
    if (currentState is SettingsLoadedState) {
      emit(currentState.copyWith(locale: event.locale));
      await updateLocaleUseCase(event.locale);
    }
  }

  Future<void> _onChangeThemeMode(
    ChangeThemeModeEvent event,
    Emitter<SettingsState> emit,
  ) async {
    final currentState = state;
    if (currentState is SettingsLoadedState) {
      emit(currentState.copyWith(themeMode: event.themeMode));
      await updateThemeModeUseCase(event.themeMode);
    }
  }
}
