import 'package:gameapp/core/services/logger_service.dart';
import 'package:gameapp/product/models/user/user_model.dart';
import 'package:gameapp/product/services/user_service.dart';
import 'package:stacked/stacked.dart';

class LeaderboardViewModel extends BaseViewModel {
  List<UserModel> _userList = [];
  String? _errorMessage;
  
  List<UserModel> get userList => _userList;
  String? get errorMessage => _errorMessage;

  void onViewModelReady() {
    fetchUsers();
  }

  Future<void> fetchUsers() async {
    try {
      setBusy(true);
      _errorMessage = null;
      final result = await UserService.instance.fetchUsers();
      if (result.isSuccess && result.data != null) {
        _userList = List<UserModel>.from(result.data as List);
        notifyListeners();
      } else {
        _errorMessage = result.errorMessage ?? 'Failed to load leaderboard';
        LoggerService.instance.warning(
          'Failed to fetch users: $_errorMessage',
          tag: 'LeaderboardViewModel',
        );
        notifyListeners();
      }
    } catch (e, stackTrace) {
      _errorMessage = 'An unexpected error occurred';
      _userList = [];
      LoggerService.instance.error(
        'Error fetching leaderboard',
        error: e,
        stackTrace: stackTrace,
        tag: 'LeaderboardViewModel',
      );
      notifyListeners();
    } finally {
      setBusy(false);
    }
  }
}
