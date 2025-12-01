// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'streak_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StreakEntityImpl _$$StreakEntityImplFromJson(Map<String, dynamic> json) =>
    _$StreakEntityImpl(
      currentStreak: (json['currentStreak'] as num).toInt(),
      longestStreak: (json['longestStreak'] as num).toInt(),
      totalCompletions: (json['totalCompletions'] as num).toInt(),
      completionRate: (json['completionRate'] as num).toDouble(),
      completionDates: (json['completionDates'] as List<dynamic>)
          .map((e) => DateTime.parse(e as String))
          .toList(),
      missingDates: (json['missingDates'] as List<dynamic>)
          .map((e) => DateTime.parse(e as String))
          .toList(),
    );

Map<String, dynamic> _$$StreakEntityImplToJson(_$StreakEntityImpl instance) =>
    <String, dynamic>{
      'currentStreak': instance.currentStreak,
      'longestStreak': instance.longestStreak,
      'totalCompletions': instance.totalCompletions,
      'completionRate': instance.completionRate,
      'completionDates': instance.completionDates
          .map((e) => e.toIso8601String())
          .toList(),
      'missingDates': instance.missingDates
          .map((e) => e.toIso8601String())
          .toList(),
    };
