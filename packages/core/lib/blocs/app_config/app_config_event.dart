import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

abstract class AppConfigEvent extends Equatable {
  const AppConfigEvent();

  @override
  List<Object?> get props => <Object?>[];
}

class ChangeLocale extends AppConfigEvent {
  const ChangeLocale(this.locale);

  final Locale locale;

  @override
  List<Object?> get props => <Object?>[locale];
}

class ChangeThemeMode extends AppConfigEvent {
  const ChangeThemeMode(this.themeMode);

  final ThemeMode themeMode;

  @override
  List<Object?> get props => <Object?>[themeMode];
}
