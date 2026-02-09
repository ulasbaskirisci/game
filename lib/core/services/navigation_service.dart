import 'package:flutter/material.dart';

import '../../product/navigate/navigation_enums.dart';

NavigationService get ns => NavigationService.instance;

abstract class INavigationService {
  Future<T?> navigateToPage<T>(NavEnums nav, {Object? data});
  Future<T?> navigateToPageClear<T>(NavEnums nav, {Object? data});
  void pop<T extends Object?>([T? object]);
}

class NavigationService implements INavigationService {
  static NavigationService? _instance;
  static NavigationService get instance {
    _instance ??= NavigationService._init();
    return _instance!;
  }

  NavigationService._init();

  final GlobalKey<NavigatorState> navigatorKey = GlobalKey();

  BuildContext? get _context => navigatorKey.currentState?.overlay?.context;
  BuildContext get context {
    final context = _context;
    if (context == null) {
      throw StateError('NavigationService context is not available. Make sure the app is initialized.');
    }
    return context;
  }

  @override
  Future<T?> navigateToPage<T>(NavEnums nav, {Object? data}) async {
    return await navigatorKey.currentState?.pushNamed(nav.rawValue, arguments: data);
  }

  @override
  Future<T?> navigateToPageClear<T>(NavEnums nav, {Object? data}) async {
    return await navigatorKey.currentState
        ?.pushNamedAndRemoveUntil(nav.rawValue, (Route<dynamic> route) => false, arguments: data);
  }

  @override
  void pop<T extends Object?>([T? object]) {
    navigatorKey.currentState?.pop(object);
  }
}
