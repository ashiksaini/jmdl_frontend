import 'package:delivery_partner/home/home_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jmdl_core/blocs/app_config/app_config_bloc.dart';
import 'package:jmdl_core/blocs/app_config/app_config_state.dart';
import 'package:jmdl_theme/app_theme.dart';

class DeliveryPartnerApp extends StatelessWidget {
  const DeliveryPartnerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppConfigBloc, AppConfigState>(
      listener: (BuildContext context, AppConfigState state) {
        print("as:$state");
      },
      builder: (BuildContext context, AppConfigState? state) {
    print("""dfnalksd111111111111111fklandlsfa ${state?.locale}""");
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          themeMode: state?.themeMode,
          theme: AppTheme.deliveryPartner().lightTheme.toThemeData(),
          darkTheme: AppTheme.deliveryPartner().darkTheme.toThemeData(),
          home: const HomePage(),
        );
      },
    );
  }
}
