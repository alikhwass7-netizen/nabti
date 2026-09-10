import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class AppSettingsEntity extends Equatable {
  final Locale locale;
  final ThemeMode themeMode;

  const AppSettingsEntity({required this.locale, required this.themeMode});

  AppSettingsEntity copyWith({Locale? locale, ThemeMode? themeMode}) {
    return AppSettingsEntity(
      locale: locale ?? this.locale,
      themeMode: themeMode ?? this.themeMode,
    );
  }

  @override
  List<Object?> get props => [locale, themeMode];
}
