import 'package:delivery_partner/delivery_partner_app.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jmdl_core/blocs/app_config/app_config_bloc.dart';
import 'package:jmdl_shared_assets/assets/gen/assets.gen.dart';
import 'package:jmdl_shared_assets/localization/supported_locale.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

Future<void> launchApp() async {
  print("""${Assets.package}/assets/translations/""");
  await EasyLocalization.ensureInitialized();

  runApp(
    EasyLocalization(
      supportedLocales: AppLocales.supportedLocales,
      path: 'assets/translations',
      fallbackLocale: const Locale('hi'),
      child: MultiBlocProvider(
        providers: [
          BlocProvider<AppConfigBloc>(
            create: (_) => AppConfigBloc(),
          ),
        ],
        child: const DeliveryPartnerApp(),
      ),
    ),
  );
}
