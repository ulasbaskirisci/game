import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gameapp/core/models/simple_result.dart';
import 'package:gameapp/core/services/logger_service.dart';
import 'package:gameapp/product/models/user/user_model.dart';
import 'package:gameapp/product/providers/general_provider.dart';
import 'package:provider/provider.dart';

import '../../core/services/navigation_service.dart';

class UserService {
  static UserService? _instance;
  static UserService get instance {
    _instance ??= UserService._init();
    return _instance!;
  }

  UserService._init();

  Future<SimpleResult<UserModel>> saveUser() async {
    try {
      DocumentReference ref = FirebaseFirestore.instance.collection('users').doc();
      UserModel user = UserModel(ref.id, 'user${Random().nextInt(99999)}', 0, 0);
      await ref.set(user.toJson());

      LoggerService.instance.info('User saved successfully: ${user.id}', tag: 'UserService');
      return SimpleResult(isSuccess: true, data: user);
    } catch (e, stackTrace) {
      final errorMessage = 'Failed to save user: ${e.toString()}';
      LoggerService.instance.error(
        errorMessage,
        error: e,
        stackTrace: stackTrace,
        tag: 'UserService',
      );
      return SimpleResult(isSuccess: false, errorMessage: errorMessage);
    }
  }

  Future<SimpleResult<UserModel>> getUser(String id) async {
    try {
      DocumentReference ref = FirebaseFirestore.instance.collection('users').doc(id);
      final docSnapshot = await ref.get();
      
      if (!docSnapshot.exists) {
        final errorMessage = 'User not found with id: $id';
        LoggerService.instance.warning(errorMessage, tag: 'UserService');
        return SimpleResult(isSuccess: false, errorMessage: errorMessage);
      }

      UserModel user = UserModel.fromJson(docSnapshot.data() as Map<String, dynamic>);
      return SimpleResult(isSuccess: true, data: user);
    } catch (e, stackTrace) {
      final errorMessage = 'Failed to get user: ${e.toString()}';
      LoggerService.instance.error(
        errorMessage,
        error: e,
        stackTrace: stackTrace,
        tag: 'UserService',
      );
      return SimpleResult(isSuccess: false, errorMessage: errorMessage);
    }
  }

  Future<void> setUserScore(String id, int newScore) async {
    try {
      DocumentReference ref = FirebaseFirestore.instance.collection('users').doc(id);
      await ref.update({'highScore': newScore});
      SimpleResult result = await getUser(id);
      // ignore: use_build_context_synchronously
      if (result.isSuccess) {
        ns.context.read<GeneralProvider>().user = result.data;
        LoggerService.instance.info('User score updated: $newScore', tag: 'UserService');
      } else {
        LoggerService.instance.warning(
          'Score updated but failed to refresh user: ${result.errorMessage}',
          tag: 'UserService',
        );
      }
    } catch (e, stackTrace) {
      LoggerService.instance.error(
        'Failed to set user score',
        error: e,
        stackTrace: stackTrace,
        tag: 'UserService',
      );
    }
  }

  Future<SimpleResult<List<UserModel>>> fetchUsers() async {
    try {
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('users')
          .orderBy('highScore', descending: true)
          .get();
      
      List<UserModel> userList = [];
      for (var element in snapshot.docs) {
        try {
          userList.add(UserModel.fromJson(element.data() as Map<String, dynamic>));
        } catch (e) {
          LoggerService.instance.warning(
            'Failed to parse user document: ${element.id}',
            error: e,
            tag: 'UserService',
          );
        }
      }
      
      LoggerService.instance.info('Fetched ${userList.length} users', tag: 'UserService');
      return SimpleResult(isSuccess: true, data: userList);
    } catch (e, stackTrace) {
      final errorMessage = 'Failed to fetch users: ${e.toString()}';
      LoggerService.instance.error(
        errorMessage,
        error: e,
        stackTrace: stackTrace,
        tag: 'UserService',
      );
      return SimpleResult(isSuccess: false, errorMessage: errorMessage);
    }
  }
}
