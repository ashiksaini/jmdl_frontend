import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jmdl_core/blocs/app_config/app_config_event.dart';
import 'package:jmdl_core/blocs/app_config/app_config_state.dart';

class AppConfigBloc extends Bloc<AppConfigEvent, AppConfigState> {
  AppConfigBloc()
    : super(
        const AppConfigState(
          locale: Locale('en'),
          themeMode: ThemeMode.system,
        ),
      ) {
    on<ChangeLocale>(_onChangeLocale);
    on<ChangeThemeMode>(_onChangeThemeMode);
  }

  void _onChangeLocale(ChangeLocale event, Emitter<AppConfigState> emit) {
    emit(state.copyWith(locale: event.locale));
  }

  void _onChangeThemeMode(ChangeThemeMode event, Emitter<AppConfigState> emit) {
    emit(state.copyWith(themeMode: event.themeMode));
  }
}
