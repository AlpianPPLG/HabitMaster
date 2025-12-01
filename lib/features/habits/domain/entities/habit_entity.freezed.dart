// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

HabitEntity _$HabitEntityFromJson(Map<String, dynamic> json) {
  return _HabitEntity.fromJson(json);
}

/// @nodoc
mixin _$HabitEntity {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  Color get color => throw _privateConstructorUsedError;
  String get icon => throw _privateConstructorUsedError;
  HabitFrequency get frequency => throw _privateConstructorUsedError;
  List<int> get targetDays =>
      throw _privateConstructorUsedError; // Weekday numbers 1-7 (Monday-Sunday)
  int get goalCount => throw _privateConstructorUsedError;
  bool get hasReminder => throw _privateConstructorUsedError;
  TimeOfDay? get reminderTime => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;
  bool get isArchived => throw _privateConstructorUsedError;
  int get currentStreak => throw _privateConstructorUsedError;
  int get longestStreak => throw _privateConstructorUsedError;
  int get totalCompletions => throw _privateConstructorUsedError;

  /// Serializes this HabitEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HabitEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HabitEntityCopyWith<HabitEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HabitEntityCopyWith<$Res> {
  factory $HabitEntityCopyWith(
    HabitEntity value,
    $Res Function(HabitEntity) then,
  ) = _$HabitEntityCopyWithImpl<$Res, HabitEntity>;
  @useResult
  $Res call({
    String id,
    String name,
    String? description,
    Color color,
    String icon,
    HabitFrequency frequency,
    List<int> targetDays,
    int goalCount,
    bool hasReminder,
    TimeOfDay? reminderTime,
    DateTime createdAt,
    DateTime updatedAt,
    bool isArchived,
    int currentStreak,
    int longestStreak,
    int totalCompletions,
  });
}

/// @nodoc
class _$HabitEntityCopyWithImpl<$Res, $Val extends HabitEntity>
    implements $HabitEntityCopyWith<$Res> {
  _$HabitEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HabitEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
    Object? color = null,
    Object? icon = null,
    Object? frequency = null,
    Object? targetDays = null,
    Object? goalCount = null,
    Object? hasReminder = null,
    Object? reminderTime = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? isArchived = null,
    Object? currentStreak = null,
    Object? longestStreak = null,
    Object? totalCompletions = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            color: null == color
                ? _value.color
                : color // ignore: cast_nullable_to_non_nullable
                      as Color,
            icon: null == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
                      as String,
            frequency: null == frequency
                ? _value.frequency
                : frequency // ignore: cast_nullable_to_non_nullable
                      as HabitFrequency,
            targetDays: null == targetDays
                ? _value.targetDays
                : targetDays // ignore: cast_nullable_to_non_nullable
                      as List<int>,
            goalCount: null == goalCount
                ? _value.goalCount
                : goalCount // ignore: cast_nullable_to_non_nullable
                      as int,
            hasReminder: null == hasReminder
                ? _value.hasReminder
                : hasReminder // ignore: cast_nullable_to_non_nullable
                      as bool,
            reminderTime: freezed == reminderTime
                ? _value.reminderTime
                : reminderTime // ignore: cast_nullable_to_non_nullable
                      as TimeOfDay?,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            isArchived: null == isArchived
                ? _value.isArchived
                : isArchived // ignore: cast_nullable_to_non_nullable
                      as bool,
            currentStreak: null == currentStreak
                ? _value.currentStreak
                : currentStreak // ignore: cast_nullable_to_non_nullable
                      as int,
            longestStreak: null == longestStreak
                ? _value.longestStreak
                : longestStreak // ignore: cast_nullable_to_non_nullable
                      as int,
            totalCompletions: null == totalCompletions
                ? _value.totalCompletions
                : totalCompletions // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$HabitEntityImplCopyWith<$Res>
    implements $HabitEntityCopyWith<$Res> {
  factory _$$HabitEntityImplCopyWith(
    _$HabitEntityImpl value,
    $Res Function(_$HabitEntityImpl) then,
  ) = __$$HabitEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String? description,
    Color color,
    String icon,
    HabitFrequency frequency,
    List<int> targetDays,
    int goalCount,
    bool hasReminder,
    TimeOfDay? reminderTime,
    DateTime createdAt,
    DateTime updatedAt,
    bool isArchived,
    int currentStreak,
    int longestStreak,
    int totalCompletions,
  });
}

/// @nodoc
class __$$HabitEntityImplCopyWithImpl<$Res>
    extends _$HabitEntityCopyWithImpl<$Res, _$HabitEntityImpl>
    implements _$$HabitEntityImplCopyWith<$Res> {
  __$$HabitEntityImplCopyWithImpl(
    _$HabitEntityImpl _value,
    $Res Function(_$HabitEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of HabitEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
    Object? color = null,
    Object? icon = null,
    Object? frequency = null,
    Object? targetDays = null,
    Object? goalCount = null,
    Object? hasReminder = null,
    Object? reminderTime = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? isArchived = null,
    Object? currentStreak = null,
    Object? longestStreak = null,
    Object? totalCompletions = null,
  }) {
    return _then(
      _$HabitEntityImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        color: null == color
            ? _value.color
            : color // ignore: cast_nullable_to_non_nullable
                  as Color,
        icon: null == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
                  as String,
        frequency: null == frequency
            ? _value.frequency
            : frequency // ignore: cast_nullable_to_non_nullable
                  as HabitFrequency,
        targetDays: null == targetDays
            ? _value._targetDays
            : targetDays // ignore: cast_nullable_to_non_nullable
                  as List<int>,
        goalCount: null == goalCount
            ? _value.goalCount
            : goalCount // ignore: cast_nullable_to_non_nullable
                  as int,
        hasReminder: null == hasReminder
            ? _value.hasReminder
            : hasReminder // ignore: cast_nullable_to_non_nullable
                  as bool,
        reminderTime: freezed == reminderTime
            ? _value.reminderTime
            : reminderTime // ignore: cast_nullable_to_non_nullable
                  as TimeOfDay?,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        isArchived: null == isArchived
            ? _value.isArchived
            : isArchived // ignore: cast_nullable_to_non_nullable
                  as bool,
        currentStreak: null == currentStreak
            ? _value.currentStreak
            : currentStreak // ignore: cast_nullable_to_non_nullable
                  as int,
        longestStreak: null == longestStreak
            ? _value.longestStreak
            : longestStreak // ignore: cast_nullable_to_non_nullable
                  as int,
        totalCompletions: null == totalCompletions
            ? _value.totalCompletions
            : totalCompletions // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$HabitEntityImpl implements _HabitEntity {
  const _$HabitEntityImpl({
    required this.id,
    required this.name,
    this.description,
    required this.color,
    required this.icon,
    required this.frequency,
    required final List<int> targetDays,
    required this.goalCount,
    required this.hasReminder,
    this.reminderTime,
    required this.createdAt,
    required this.updatedAt,
    required this.isArchived,
    required this.currentStreak,
    required this.longestStreak,
    required this.totalCompletions,
  }) : _targetDays = targetDays;

  factory _$HabitEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$HabitEntityImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String? description;
  @override
  final Color color;
  @override
  final String icon;
  @override
  final HabitFrequency frequency;
  final List<int> _targetDays;
  @override
  List<int> get targetDays {
    if (_targetDays is EqualUnmodifiableListView) return _targetDays;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_targetDays);
  }

  // Weekday numbers 1-7 (Monday-Sunday)
  @override
  final int goalCount;
  @override
  final bool hasReminder;
  @override
  final TimeOfDay? reminderTime;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  final bool isArchived;
  @override
  final int currentStreak;
  @override
  final int longestStreak;
  @override
  final int totalCompletions;

  @override
  String toString() {
    return 'HabitEntity(id: $id, name: $name, description: $description, color: $color, icon: $icon, frequency: $frequency, targetDays: $targetDays, goalCount: $goalCount, hasReminder: $hasReminder, reminderTime: $reminderTime, createdAt: $createdAt, updatedAt: $updatedAt, isArchived: $isArchived, currentStreak: $currentStreak, longestStreak: $longestStreak, totalCompletions: $totalCompletions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HabitEntityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.frequency, frequency) ||
                other.frequency == frequency) &&
            const DeepCollectionEquality().equals(
              other._targetDays,
              _targetDays,
            ) &&
            (identical(other.goalCount, goalCount) ||
                other.goalCount == goalCount) &&
            (identical(other.hasReminder, hasReminder) ||
                other.hasReminder == hasReminder) &&
            (identical(other.reminderTime, reminderTime) ||
                other.reminderTime == reminderTime) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.isArchived, isArchived) ||
                other.isArchived == isArchived) &&
            (identical(other.currentStreak, currentStreak) ||
                other.currentStreak == currentStreak) &&
            (identical(other.longestStreak, longestStreak) ||
                other.longestStreak == longestStreak) &&
            (identical(other.totalCompletions, totalCompletions) ||
                other.totalCompletions == totalCompletions));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    description,
    color,
    icon,
    frequency,
    const DeepCollectionEquality().hash(_targetDays),
    goalCount,
    hasReminder,
    reminderTime,
    createdAt,
    updatedAt,
    isArchived,
    currentStreak,
    longestStreak,
    totalCompletions,
  );

  /// Create a copy of HabitEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HabitEntityImplCopyWith<_$HabitEntityImpl> get copyWith =>
      __$$HabitEntityImplCopyWithImpl<_$HabitEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HabitEntityImplToJson(this);
  }
}

abstract class _HabitEntity implements HabitEntity {
  const factory _HabitEntity({
    required final String id,
    required final String name,
    final String? description,
    required final Color color,
    required final String icon,
    required final HabitFrequency frequency,
    required final List<int> targetDays,
    required final int goalCount,
    required final bool hasReminder,
    final TimeOfDay? reminderTime,
    required final DateTime createdAt,
    required final DateTime updatedAt,
    required final bool isArchived,
    required final int currentStreak,
    required final int longestStreak,
    required final int totalCompletions,
  }) = _$HabitEntityImpl;

  factory _HabitEntity.fromJson(Map<String, dynamic> json) =
      _$HabitEntityImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String? get description;
  @override
  Color get color;
  @override
  String get icon;
  @override
  HabitFrequency get frequency;
  @override
  List<int> get targetDays; // Weekday numbers 1-7 (Monday-Sunday)
  @override
  int get goalCount;
  @override
  bool get hasReminder;
  @override
  TimeOfDay? get reminderTime;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;
  @override
  bool get isArchived;
  @override
  int get currentStreak;
  @override
  int get longestStreak;
  @override
  int get totalCompletions;

  /// Create a copy of HabitEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HabitEntityImplCopyWith<_$HabitEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
