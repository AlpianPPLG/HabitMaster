// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habit_log_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$HabitLogEntityImpl _$$HabitLogEntityImplFromJson(Map<String, dynamic> json) =>
    _$HabitLogEntityImpl(
      id: json['id'] as String,
      habitId: json['habitId'] as String,
      completedAt: DateTime.parse(json['completedAt'] as String),
      completionDate: DateTime.parse(json['completionDate'] as String),
      note: json['note'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$HabitLogEntityImplToJson(
  _$HabitLogEntityImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'habitId': instance.habitId,
  'completedAt': instance.completedAt.toIso8601String(),
  'completionDate': instance.completionDate.toIso8601String(),
  'note': instance.note,
  'createdAt': instance.createdAt.toIso8601String(),
};
