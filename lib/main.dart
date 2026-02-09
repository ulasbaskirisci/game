import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:gameapp/core/services/navigation_service.dart';
import 'package:gameapp/product/constants/product_constants.dart';
import 'package:gameapp/product/extension/init_widget_extension.dart';
import 'package:gameapp/product/init/application_init.dart';
import 'package:gameapp/product/init/language_manager.dart';
import 'package:gameapp/product/init/theme_manager.dart';
import 'package:gameapp/product/navigate/navigation_route.dart';
import 'package:gameapp/core/services/logger_service.dart';
import 'package:provider/provider.dart';

void main() async {
  try {
    final appInit = ApplicationInit();
    await appInit.firstlyInit();
    runApp(const MyApp().easyLocalization.multiProvider);
  } catch (e, stackTrace) {
    LoggerService.instance.error(
      'Failed to initialize application',
      error: e,
      stackTrace: stackTrace,
      tag: 'main',
    );
    rethrow;
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final easyLocalization = EasyLocalization.of(context)!;

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).requestFocus(FocusNode());
      },
      child: MaterialApp(
        title: ProductConstants.instance.appName,
        debugShowCheckedModeBanner: false,
        localizationsDelegates: easyLocalization.delegates,
        supportedLocales: LanguageManager.instance.supportLocales,
        locale: easyLocalization.locale,
        theme: context.read<ThemeManager>().currentTheme,
        navigatorKey: NavigationService.instance.navigatorKey,
        onGenerateRoute: NavigationRoute().generateRoute,
      ),
    );
  }
}
