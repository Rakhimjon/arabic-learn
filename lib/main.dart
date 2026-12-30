import 'dart:async';

import 'package:arabic_learn/presentation/routes/app_router.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

import 'application/device_info/device_info_cubit.dart';
import 'application/theme/theme_cubit.dart';
import 'common/theme/themes.dart';
import 'common/widgets/app.dart';
import 'di.dart';
import 'firebase_options.dart';
import 'infrastructure/services/sync/sync_service.dart';

void main() {
  runZonedGuarded(
    () async {
      await setupConfigs();
      // Sync is set up for web, Android and iOS; other platforms work offline.
      final firebase =
          kIsWeb ||
          defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS;
      await setupDI();

      runApp(
        App(
          localesPath: 'assets/tr',
          supportedLocales: const [Locale('uz', 'UZ'), Locale('en', 'US')],
          builder: (locales) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (_) => di<ThemeCubit>()..init()),
              BlocProvider(create: (_) => di<DeviceInfoCubit>()..projectInfo()),
            ],
            child: const MyApp(),
          ),
        ),
      );
      // After runApp: lessons work without Firebase, so a slow or blocked
      // network must not delay the first screen.
      if (firebase) {
        await di<SyncService>().connect(
          () => Firebase.initializeApp(
            options: DefaultFirebaseOptions.currentPlatform,
          ),
        );
      }
    },
    (error, stack) {
      if (kDebugMode) {
        print(error);
        print(stack);
      }
      // if you need crashlytics
      // FirebaseCrashlytics.instance.recordError(error, stack);
    },
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: context.read<DeviceInfoCubit>().state.projectInfo.appName,
      debugShowCheckedModeBanner: false,
      routerConfig: router,
      builder: (context, child) => GestureDetector(
        // hide keyboard
        excludeFromSemantics: true,
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        behavior: HitTestBehavior.translucent,
        // Full window; IosPage keeps the content itself to a readable width.
        child: EasyLoading.init()(context, child),
      ),
      theme: AppTheme.theme(.light),
      darkTheme: AppTheme.theme(.dark),
      themeMode: context.watch<ThemeCubit>().state.themeMode,
      supportedLocales: context.supportedLocales,
      localizationsDelegates: context.localizationDelegates,
      locale: context.locale,
    );
  }
}
