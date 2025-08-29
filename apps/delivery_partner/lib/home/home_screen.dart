import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jmdl_core/blocs/app_config/app_config_bloc.dart';
import 'package:jmdl_core/blocs/app_config/app_config_event.dart';
import 'package:jmdl_core/blocs/app_config/app_config_state.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final AppConfigBloc bloc = context.read<AppConfigBloc>();

    return Scaffold(
          appBar: AppBar(
            title: Text('app.title').tr(),
          ),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('home.greeting').tr(namedArgs: {'name': 'Ashik'}),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Dark Mode'),
                    Switch(
                      value: bloc.state.themeMode == ThemeMode.dark,
                      onChanged: (value) {
                        bloc.add(ChangeThemeMode(
                          value ? ThemeMode.dark : ThemeMode.light,
                        ));
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        context.setLocale(context.supportedLocales[0]);
                      },
                      child: const Text('English'),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () {
                        context.setLocale(context.supportedLocales[1]);
                      },
                      child: const Text('Hindi'),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () {
                         context.setLocale(context.supportedLocales[2]);
                      },
                      child: const Text('Tamil'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
  }
}

