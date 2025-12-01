/// Custom exceptions for the application
class AppException implements Exception {
  final String message;
  final StackTrace? stackTrace;
  
  AppException(this.message, [this.stackTrace]);
  
  @override
  String toString() => 'AppException: $message';
}

class DatabaseException extends AppException {
  DatabaseException(super.message, [super.stackTrace]);
  
  @override
  String toString() => 'DatabaseException: $message';
}

class ValidationException extends AppException {
  final Map<String, String>? errors;
  
  ValidationException(super.message, {this.errors, super.stackTrace});
  
  @override
  String toString() {
    if (errors != null && errors!.isNotEmpty) {
      return 'ValidationException: $message\nErrors: ${errors!.entries.map((e) => '${e.key}: ${e.value}').join(', ')}';
    }
    return 'ValidationException: $message';
  }
}

class NotFoundException extends AppException {
  final String? entityType;
  final String? entityId;
  
  NotFoundException(
    super.message, {
    this.entityType,
    this.entityId,
    super.stackTrace,
  });
  
  @override
  String toString() {
    if (entityType != null) {
      return 'NotFoundException: $entityType not found${entityId != null ? ' (ID: $entityId)' : ''}';
    }
    return 'NotFoundException: $message';
  }
}

class PermissionException extends AppException {
  final String? requiredPermission;
  
  PermissionException(super.message, {this.requiredPermission, super.stackTrace});
  
  @override
  String toString() {
    if (requiredPermission != null) {
      return 'PermissionException: $message (Required: $requiredPermission)';
    }
    return 'PermissionException: $message';
  }
}
