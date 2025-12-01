import 'package:freezed_annotation/freezed_annotation.dart';

part 'failure.freezed.dart';

/// Base class for all failures in the application
/// Using Freezed for immutable failure classes
@freezed
class Failure with _$Failure {
  const factory Failure.database({
    required String message,
    StackTrace? stackTrace,
  }) = DatabaseFailure;
  
  const factory Failure.validation({
    required String message,
    Map<String, String>? errors,
  }) = ValidationFailure;
  
  const factory Failure.notFound({
    required String message,
    String? entityType,
    String? entityId,
  }) = NotFoundFailure;
  
  const factory Failure.unexpected({
    required String message,
    Object? exception,
    StackTrace? stackTrace,
  }) = UnexpectedFailure;
  
  const factory Failure.permission({
    required String message,
    String? requiredPermission,
  }) = PermissionFailure;
}

/// Extension to get user-friendly error messages
extension FailureX on Failure {
  String get userMessage => when(
    database: (message, _) => 'Database error: $message',
    validation: (message, errors) {
      if (errors != null && errors.isNotEmpty) {
        return '$message\n${errors.entries.map((e) => '${e.key}: ${e.value}').join('\n')}';
      }
      return message;
    },
    notFound: (message, entityType, entityId) {
      if (entityType != null) {
        return '$entityType not found${entityId != null ? ' (ID: $entityId)' : ''}';
      }
      return message;
    },
    unexpected: (message, _, __) => 'Unexpected error: $message',
    permission: (message, permission) {
      if (permission != null) {
        return 'Permission required: $permission';
      }
      return message;
    },
  );
}
