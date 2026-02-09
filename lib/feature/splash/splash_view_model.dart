import 'package:gameapp/core/services/logger_service.dart';
import 'package:gameapp/core/services/navigation_service.dart';
import 'package:gameapp/product/init/shared_manager.dart';
import 'package:gameapp/product/models/user/user_model.dart';
import 'package:gameapp/product/navigate/navigation_enums.dart';
import 'package:gameapp/product/providers/general_provider.dart';
import 'package:gameapp/product/services/user_service.dart';
import 'package:provider/provider.dart';
import 'package:stacked/stacked.dart';

class SplashViewModel extends BaseViewModel {
  void onViewModelReady() {
    _initializeUser();
  }

  Future<void> _initializeUser() async {
    try {
      setBusy(true);
      final userId = SharedManager.instance.getStringValue(SharedKeys.userId);
      UserModel? user;

      if (userId != null) {
        final result = await UserService.instance.getUser(userId);
        if (result.isSuccess) {
          user = result.data;
        } else {
          LoggerService.instance.warning(
            'Failed to get user: ${result.errorMessage ?? "Unknown error"}',
            tag: 'SplashViewModel',
          );
        }
      } else {
        final result = await UserService.instance.saveUser();
        if (result.isSuccess && result.data != null) {
          user = result.data;
          if (user?.id != null) {
            SharedManager.instance.setStringValue(SharedKeys.userId, user!.id!);
          }
          if (user?.username != null) {
            SharedManager.instance
                .setStringValue(SharedKeys.username, user!.username!);
          }
        } else {
          LoggerService.instance.error(
            'Failed to save user: ${result.errorMessage ?? "Unknown error"}',
            tag: 'SplashViewModel',
          );
        }
      }

      if (user != null) {
        NavigationService.instance.context.read<GeneralProvider>().user = user;
      }

      NavigationService.instance.navigateToPageClear(NavEnums.menu);
    } catch (e, stackTrace) {
      LoggerService.instance.error(
        'Critical error during user initialization',
        error: e,
        stackTrace: stackTrace,
        tag: 'SplashViewModel',
      );
      NavigationService.instance.navigateToPageClear(NavEnums.menu);
    } finally {
      setBusy(false);
    }
  }
}
