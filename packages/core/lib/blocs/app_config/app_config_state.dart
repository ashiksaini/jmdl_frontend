import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class AppConfigState extends Equatable {
  const AppConfigState({
    required this.locale,
    required this.themeMode,
  });

  final Locale? locale;
  final ThemeMode? themeMode;

  AppConfigState copyWith({
    Locale? locale,
    ThemeMode? themeMode,
  }) {
    return AppConfigState(
      locale: locale ?? this.locale,
      themeMode: themeMode ?? this.themeMode,
    );
  }

  @override
  List<Object?> get props => [locale, themeMode];
}
