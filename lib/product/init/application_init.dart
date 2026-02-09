import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/services/logger_service.dart';
import '../../firebase_options.dart';
import 'shared_manager.dart';
import 'timezone_init.dart';

class ApplicationInit {
  Future<void> firstlyInit() async {
    try {
      WidgetsFlutterBinding.ensureInitialized();
      LoggerService.instance.info('Application initialization started');
      
      await _setPreferredOrientations();
      await _initEasyLocalization();
      await _initFirebase();
      TimezoneInit().init();
      SharedManager.instance.initSharedManager();
      
      LoggerService.instance.info('Application initialization completed successfully');
    } catch (e, stackTrace) {
      LoggerService.instance.error(
        'Critical error during application initialization',
        error: e,
        stackTrace: stackTrace,
        tag: 'ApplicationInit',
      );
      rethrow;
    }
  }

  Future<void> _setPreferredOrientations() async {
    try {
      await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    } catch (e, stackTrace) {
      LoggerService.instance.warning(
        'Failed to set preferred orientations',
        error: e,
        stackTrace: stackTrace,
        tag: 'ApplicationInit',
      );
    }
  }

  Future<void> _initEasyLocalization() async {
    try {
      EasyLocalization.logger.enableBuildModes = [];
      await EasyLocalization.ensureInitialized();
      LoggerService.instance.info('EasyLocalization initialized');
    } catch (e, stackTrace) {
      LoggerService.instance.error(
        'Failed to initialize EasyLocalization',
        error: e,
        stackTrace: stackTrace,
        tag: 'ApplicationInit',
      );
      rethrow;
    }
  }

  Future<void> _initFirebase() async {
    try {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      LoggerService.instance.info('Firebase initialized');
    } catch (e, stackTrace) {
      LoggerService.instance.error(
        'Failed to initialize Firebase',
        error: e,
        stackTrace: stackTrace,
        tag: 'ApplicationInit',
      );
      rethrow;
    }
  }
}
