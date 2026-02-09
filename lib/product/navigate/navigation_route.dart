import 'package:flutter/material.dart';
import 'package:gameapp/feature/gameplay/gameplay_view.dart';
import 'package:gameapp/feature/leaderboard/leaderboard_view.dart';
import 'package:gameapp/feature/mainmenu/mainmenu_view.dart';
import 'package:gameapp/feature/settings_screen/settings_view.dart';
import 'package:gameapp/feature/splash/splash_view.dart';
import 'navigation_enums.dart';

class NavigationRoute {
  Route<dynamic> generateRoute(RouteSettings settings) {
    final routeName = settings.name;
    if (routeName == null) {
      return _normalNavigate(const SplashView());
    }

    final navEnum = routeName.navValue;
    
    switch (navEnum) {
      case NavEnums.init:
        return _normalNavigate(const SplashView(), settings: settings);
      case NavEnums.menu:
        return _normalNavigate(const MainMenuView(), settings: settings);
      case NavEnums.gameplay:
        return _normalNavigate(const GameplayView(), settings: settings);
      case NavEnums.settings:
        return _normalNavigate(const SettingsView(), settings: settings);
      case NavEnums.leaderboard:
        return _normalNavigate(const LeaderboardView(), settings: settings);
    }
  }

  MaterialPageRoute _normalNavigate(
    Widget widget, {
    RouteSettings? settings,
    bool isFullScreen = false,
  }) {
    return MaterialPageRoute(
      builder: (context) => widget,
      settings: settings,
      fullscreenDialog: isFullScreen,
    );
  }
}
