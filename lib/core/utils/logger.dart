import 'package:flutter/foundation.dart';
import '../constants/app_config.dart';

/// Log levels
enum LogLevel {
  debug,
  info,
  warning,
  error,
}

/// Application logger utility
class Logger {
  // Private constructor to prevent instantiation
  Logger._();

  static const String _debugPrefix = '🐛 DEBUG';
  static const String _infoPrefix = 'ℹ️ INFO';
  static const String _warningPrefix = '⚠️ WARNING';
  static const String _errorPrefix = '🚨 ERROR';

  /// Log debug message
  static void debug(String message, {String? tag}) {
    _log(LogLevel.debug, message, tag: tag);
  }

  /// Log info message
  static void info(String message, {String? tag}) {
    _log(LogLevel.info, message, tag: tag);
  }

  /// Log warning message
  static void warning(String message, {String? tag}) {
    _log(LogLevel.warning, message, tag: tag);
  }

  /// Log error message
  static void error(String message, {String? tag, dynamic error, StackTrace? stackTrace}) {
    _log(LogLevel.error, message, tag: tag);
    if (error != null) {
      _log(LogLevel.error, 'Error details: $error', tag: tag);
    }
    if (stackTrace != null) {
      _log(LogLevel.error, 'Stack trace: $stackTrace', tag: tag);
    }
  }

  /// Internal logging method
  static void _log(LogLevel level, String message, {String? tag}) {
    if (!_shouldLog(level)) return;

    final timestamp = DateTime.now().toIso8601String();
    final prefix = _getPrefix(level);
    final tagString = tag != null ? '[$tag] ' : '';
    final logMessage = '$timestamp $prefix $tagString$message';

    if (kDebugMode) {
      debugPrint(logMessage);
    }

    // In production, you might want to send logs to a service
    if (AppConfig.enableAnalytics && !kDebugMode && level == LogLevel.error) {
      // TODO: Send to analytics service
    }
  }

  /// Check if we should log based on configuration
  static bool _shouldLog(LogLevel level) {
    if (kDebugMode) return true;

    // In production, only log warnings and errors
    return level == LogLevel.warning || level == LogLevel.error;
  }

  /// Get prefix for log level
  static String _getPrefix(LogLevel level) {
    switch (level) {
      case LogLevel.debug:
        return _debugPrefix;
      case LogLevel.info:
        return _infoPrefix;
      case LogLevel.warning:
        return _warningPrefix;
      case LogLevel.error:
        return _errorPrefix;
    }
  }

  /// Log API request
  static void apiRequest(String method, String url, {Map<String, dynamic>? data}) {
    debug('API Request: $method $url', tag: 'API');
    if (data != null && data.isNotEmpty) {
      debug('Request data: $data', tag: 'API');
    }
  }

  /// Log API response
  static void apiResponse(String method, String url, int statusCode, {dynamic data}) {
    info('API Response: $method $url - Status: $statusCode', tag: 'API');
    if (data != null) {
      debug('Response data: $data', tag: 'API');
    }
  }

  /// Log API error
  static void apiError(String method, String url, dynamic error) {
    Logger.error('API Error: $method $url', tag: 'API', error: error);
  }

  /// Log navigation
  static void navigation(String from, String to) {
    info('Navigation: $from -> $to', tag: 'NAVIGATION');
  }

  /// Log user action
  static void userAction(String action, {Map<String, dynamic>? data}) {
    info('User Action: $action', tag: 'USER');
    if (data != null && data.isNotEmpty) {
      debug('Action data: $data', tag: 'USER');
    }
  }

  /// Log performance metric
  static void performance(String operation, Duration duration) {
    info('Performance: $operation took ${duration.inMilliseconds}ms', tag: 'PERFORMANCE');
  }

  /// Log camera operation
  static void camera(String operation, {bool success = true, String? error}) {
    if (success) {
      info('Camera: $operation successful', tag: 'CAMERA');
    } else {
      Logger.error('Camera: $operation failed', tag: 'CAMERA', error: error);
    }
  }

  /// Log identification operation
  static void identification(String operation, {bool success = true, String? result, String? error}) {
    if (success) {
      info('Identification: $operation successful', tag: 'IDENTIFICATION');
      if (result != null) {
        debug('Identification result: $result', tag: 'IDENTIFICATION');
      }
    } else {
      Logger.error('Identification: $operation failed', tag: 'IDENTIFICATION', error: error);
    }
  }

  /// Log storage operation
  static void storage(String operation, {bool success = true, String? error}) {
    if (success) {
      debug('Storage: $operation successful', tag: 'STORAGE');
    } else {
      Logger.error('Storage: $operation failed', tag: 'STORAGE', error: error);
    }
  }
}
