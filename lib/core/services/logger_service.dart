import 'dart:developer' as developer;

enum LogLevel {
  debug,
  info,
  warning,
  error,
}

class LoggerService {
  static LoggerService? _instance;
  static LoggerService get instance {
    _instance ??= LoggerService._init();
    return _instance!;
  }

  LoggerService._init();

  void log(
    String message, {
    LogLevel level = LogLevel.info,
    Object? error,
    StackTrace? stackTrace,
    String? tag,
  }) {
    final logTag = tag ?? 'GameApp';
    DateTime.now().toIso8601String();

    switch (level) {
      case LogLevel.debug:
        developer.log(
          '[DEBUG] $message',
          name: logTag,
          time: DateTime.now(),
          error: error,
          stackTrace: stackTrace,
        );
        break;
      case LogLevel.info:
        developer.log(
          '[INFO] $message',
          name: logTag,
          time: DateTime.now(),
        );
        break;
      case LogLevel.warning:
        developer.log(
          '[WARNING] $message',
          name: logTag,
          time: DateTime.now(),
          error: error,
          stackTrace: stackTrace,
          level: 900,
        );
        break;
      case LogLevel.error:
        developer.log(
          '[ERROR] $message',
          name: logTag,
          time: DateTime.now(),
          error: error,
          stackTrace: stackTrace,
          level: 1000,
        );
        break;
    }
  }

  void debug(String message, {String? tag}) {
    log(message, level: LogLevel.debug, tag: tag);
  }

  void info(String message, {String? tag}) {
    log(message, level: LogLevel.info, tag: tag);
  }

  void warning(String message,
      {Object? error, StackTrace? stackTrace, String? tag}) {
    log(
      message,
      level: LogLevel.warning,
      error: error,
      stackTrace: stackTrace,
      tag: tag,
    );
  }

  void error(
    String message, {
    Object? error,
    StackTrace? stackTrace,
    String? tag,
  }) {
    log(
      message,
      level: LogLevel.error,
      error: error,
      stackTrace: stackTrace,
      tag: tag,
    );
  }
}
