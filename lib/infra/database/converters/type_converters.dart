import 'dart:convert';
import 'package:drift/drift.dart';

/// Type converter for List<int> to JSON string
/// Used for storing weekday numbers and other integer lists
class IntListConverter extends TypeConverter<List<int>, String> {
  const IntListConverter();
  
  @override
  List<int> fromSql(String fromDb) {
    try {
      final decoded = json.decode(fromDb);
      if (decoded is List) {
        return decoded.cast<int>();
      }
      return [];
    } catch (e) {
      return [];
    }
  }
  
  @override
  String toSql(List<int> value) {
    return json.encode(value);
  }
}

/// Type converter for DateTime to ISO8601 string
/// Ensures consistent date storage and retrieval
class DateTimeConverter extends TypeConverter<DateTime, String> {
  const DateTimeConverter();
  
  @override
  DateTime fromSql(String fromDb) {
    return DateTime.parse(fromDb);
  }
  
  @override
  String toSql(DateTime value) {
    return value.toIso8601String();
  }
}

/// Type converter for TimeOfDay-like storage (HH:mm format)
class TimeConverter extends TypeConverter<TimeOfDay, String> {
  const TimeConverter();
  
  @override
  TimeOfDay fromSql(String fromDb) {
    final parts = fromDb.split(':');
    return TimeOfDay(
      hour: int.parse(parts[0]),
      minute: int.parse(parts[1]),
    );
  }
  
  @override
  String toSql(TimeOfDay value) {
    return '${value.hour.toString().padLeft(2, '0')}:${value.minute.toString().padLeft(2, '0')}';
  }
}

/// Simple TimeOfDay class for storage
class TimeOfDay {
  final int hour;
  final int minute;
  
  const TimeOfDay({required this.hour, required this.minute});
  
  @override
  String toString() => '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
  
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TimeOfDay &&
          runtimeType == other.runtimeType &&
          hour == other.hour &&
          minute == other.minute;
  
  @override
  int get hashCode => hour.hashCode ^ minute.hashCode;
}
