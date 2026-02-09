import 'package:stacked/stacked.dart';

import '../../core/services/navigation_service.dart';

class SettingsViewModel extends BaseViewModel {
  void returnBack() {
    NavigationService.instance.pop();
  }
}
