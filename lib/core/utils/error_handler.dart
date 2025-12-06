import '../constants/app_config.dart';

/// Custom exception classes
class AppException implements Exception {
  final String message;
  final String? code;
  final dynamic originalError;

  AppException(this.message, {this.code, this.originalError});

  @override
  String toString() => 'AppException: $message';
}

class NetworkException extends AppException {
  NetworkException(String message, {String? code, dynamic originalError})
    : super(message, code: code, originalError: originalError);
}

class ValidationException extends AppException {
  ValidationException(String message, {String? code, dynamic originalError})
    : super(message, code: code, originalError: originalError);
}

class PermissionException extends AppException {
  PermissionException(String message, {String? code, dynamic originalError})
    : super(message, code: code, originalError: originalError);
}

class CameraException extends AppException {
  CameraException(String message, {String? code, dynamic originalError})
    : super(message, code: code, originalError: originalError);
}

class IdentificationException extends AppException {
  IdentificationException(String message, {String? code, dynamic originalError})
    : super(message, code: code, originalError: originalError);
}

/// Global error handler utility
class ErrorHandler {
  // Private constructor to prevent instantiation
  ErrorHandler._();

  /// Handle and display errors to the user
  static void handleError(dynamic error, {String? context}) {
    String userMessage;
    String logMessage;

    if (error is AppException) {
      userMessage = error.message;
      logMessage = 'AppException in $context: ${error.message}';
      if (error.originalError != null) {
        logMessage += ' | Original: ${error.originalError}';
      }
    } else if (error is NetworkException) {
      userMessage = AppConfig.networkErrorMessage;
      logMessage = 'NetworkException in $context: ${error.message}';
    } else if (error is ValidationException) {
      userMessage = error.message;
      logMessage = 'ValidationException in $context: ${error.message}';
    } else if (error is PermissionException) {
      userMessage = AppConfig.permissionDeniedMessage;
      logMessage = 'PermissionException in $context: ${error.message}';
    } else if (error is CameraException) {
      userMessage = AppConfig.cameraErrorMessage;
      logMessage = 'CameraException in $context: ${error.message}';
    } else if (error is IdentificationException) {
      userMessage = AppConfig.identificationErrorMessage;
      logMessage = 'IdentificationException in $context: ${error.message}';
    } else {
      userMessage = AppConfig.genericErrorMessage;
      logMessage = 'Unknown error in $context: $error';
    }

    // Log the error
    _logError(logMessage, error);

    // Error handling without snackbar
  }

  /// Log errors for debugging
  static void _logError(String message, dynamic error) {
    // In production, you might want to send this to a crash reporting service
    if (AppConfig.enableCrashReporting) {
      // TODO: Send to crash reporting service (Firebase Crashlytics, Sentry, etc.)
    }
  }

  /// Handle async operations with error handling
  static Future<T?> handleAsync<T>(
    Future<T> Function() operation, {
    String? context,
    T? fallbackValue,
    bool showError = true,
  }) async {
    try {
      return await operation();
    } catch (error) {
      if (showError) {
        handleError(error, context: context);
      } else {
        _logError('Silent error in $context: $error', error);
      }
      return fallbackValue;
    }
  }

  /// Validate input and throw ValidationException if invalid
  static void validateInput(bool condition, String message) {
    if (!condition) {
      throw ValidationException(message);
    }
  }

  /// Validate collection name
  static void validateCollectionName(String name) {
    validateInput(
      name.trim().isNotEmpty,
      'Le nom de la collection ne peut pas être vide',
    );
    validateInput(
      name.trim().length >= AppConfig.minCollectionNameLength,
      'Le nom de la collection doit contenir au moins ${AppConfig.minCollectionNameLength} caractère',
    );
    validateInput(
      name.trim().length <= AppConfig.maxCollectionNameLength,
      'Le nom de la collection ne peut pas dépasser ${AppConfig.maxCollectionNameLength} caractères',
    );
  }

  /// Validate search query
  static void validateSearchQuery(String query) {
    validateInput(
      query.trim().length >= AppConfig.minSearchQueryLength,
      'La recherche doit contenir au moins ${AppConfig.minSearchQueryLength} caractères',
    );
    validateInput(
      query.trim().length <= AppConfig.maxSearchQueryLength,
      'La recherche ne peut pas dépasser ${AppConfig.maxSearchQueryLength} caractères',
    );
  }

  /// Create network exception from HTTP status code
  static NetworkException createNetworkException(
    int statusCode,
    String message,
  ) {
    switch (statusCode) {
      case 400:
        return NetworkException(
          'Requête invalide: $message',
          code: 'BAD_REQUEST',
        );
      case 401:
        return NetworkException('Non autorisé: $message', code: 'UNAUTHORIZED');
      case 403:
        return NetworkException('Accès interdit: $message', code: 'FORBIDDEN');
      case 404:
        return NetworkException(
          'Ressource non trouvée: $message',
          code: 'NOT_FOUND',
        );
      case 429:
        return NetworkException(
          'Trop de requêtes: $message',
          code: 'RATE_LIMITED',
        );
      case 500:
        return NetworkException(
          'Erreur serveur: $message',
          code: 'SERVER_ERROR',
        );
      default:
        return NetworkException(
          'Erreur réseau ($statusCode): $message',
          code: 'NETWORK_ERROR',
        );
    }
  }
}
