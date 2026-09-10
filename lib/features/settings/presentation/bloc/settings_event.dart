import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

abstract class SettingsEvent extends Equatable {
  const SettingsEvent();

  @override
  List<Object?> get props => [];
}

class LoadSettingsEvent extends SettingsEvent {
  const LoadSettingsEvent();
}

class ChangeLocaleEvent extends SettingsEvent {
  final Locale locale;
  const ChangeLocaleEvent(this.locale);

  @override
  List<Object?> get props => [locale];
}

class ChangeThemeModeEvent extends SettingsEvent {
  final ThemeMode themeMode;
  const ChangeThemeModeEvent(this.themeMode);

  @override
  List<Object?> get props => [themeMode];
}
