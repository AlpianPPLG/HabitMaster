// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'streak_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

StreakEntity _$StreakEntityFromJson(Map<String, dynamic> json) {
  return _StreakEntity.fromJson(json);
}

/// @nodoc
mixin _$StreakEntity {
  int get currentStreak => throw _privateConstructorUsedError;
  int get longestStreak => throw _privateConstructorUsedError;
  int get totalCompletions => throw _privateConstructorUsedError;
  double get completionRate => throw _privateConstructorUsedError;
  List<DateTime> get completionDates => throw _privateConstructorUsedError;
  List<DateTime> get missingDates => throw _privateConstructorUsedError;

  /// Serializes this StreakEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StreakEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StreakEntityCopyWith<StreakEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StreakEntityCopyWith<$Res> {
  factory $StreakEntityCopyWith(
    StreakEntity value,
    $Res Function(StreakEntity) then,
  ) = _$StreakEntityCopyWithImpl<$Res, StreakEntity>;
  @useResult
  $Res call({
    int currentStreak,
    int longestStreak,
    int totalCompletions,
    double completionRate,
    List<DateTime> completionDates,
    List<DateTime> missingDates,
  });
}

/// @nodoc
class _$StreakEntityCopyWithImpl<$Res, $Val extends StreakEntity>
    implements $StreakEntityCopyWith<$Res> {
  _$StreakEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StreakEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentStreak = null,
    Object? longestStreak = null,
    Object? totalCompletions = null,
    Object? completionRate = null,
    Object? completionDates = null,
    Object? missingDates = null,
  }) {
    return _then(
      _value.copyWith(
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
            completionRate: null == completionRate
                ? _value.completionRate
                : completionRate // ignore: cast_nullable_to_non_nullable
                      as double,
            completionDates: null == completionDates
                ? _value.completionDates
                : completionDates // ignore: cast_nullable_to_non_nullable
                      as List<DateTime>,
            missingDates: null == missingDates
                ? _value.missingDates
                : missingDates // ignore: cast_nullable_to_non_nullable
                      as List<DateTime>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StreakEntityImplCopyWith<$Res>
    implements $StreakEntityCopyWith<$Res> {
  factory _$$StreakEntityImplCopyWith(
    _$StreakEntityImpl value,
    $Res Function(_$StreakEntityImpl) then,
  ) = __$$StreakEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int currentStreak,
    int longestStreak,
    int totalCompletions,
    double completionRate,
    List<DateTime> completionDates,
    List<DateTime> missingDates,
  });
}

/// @nodoc
class __$$StreakEntityImplCopyWithImpl<$Res>
    extends _$StreakEntityCopyWithImpl<$Res, _$StreakEntityImpl>
    implements _$$StreakEntityImplCopyWith<$Res> {
  __$$StreakEntityImplCopyWithImpl(
    _$StreakEntityImpl _value,
    $Res Function(_$StreakEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StreakEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentStreak = null,
    Object? longestStreak = null,
    Object? totalCompletions = null,
    Object? completionRate = null,
    Object? completionDates = null,
    Object? missingDates = null,
  }) {
    return _then(
      _$StreakEntityImpl(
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
        completionRate: null == completionRate
            ? _value.completionRate
            : completionRate // ignore: cast_nullable_to_non_nullable
                  as double,
        completionDates: null == completionDates
            ? _value._completionDates
            : completionDates // ignore: cast_nullable_to_non_nullable
                  as List<DateTime>,
        missingDates: null == missingDates
            ? _value._missingDates
            : missingDates // ignore: cast_nullable_to_non_nullable
                  as List<DateTime>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StreakEntityImpl implements _StreakEntity {
  const _$StreakEntityImpl({
    required this.currentStreak,
    required this.longestStreak,
    required this.totalCompletions,
    required this.completionRate,
    required final List<DateTime> completionDates,
    required final List<DateTime> missingDates,
  }) : _completionDates = completionDates,
       _missingDates = missingDates;

  factory _$StreakEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$StreakEntityImplFromJson(json);

  @override
  final int currentStreak;
  @override
  final int longestStreak;
  @override
  final int totalCompletions;
  @override
  final double completionRate;
  final List<DateTime> _completionDates;
  @override
  List<DateTime> get completionDates {
    if (_completionDates is EqualUnmodifiableListView) return _completionDates;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_completionDates);
  }

  final List<DateTime> _missingDates;
  @override
  List<DateTime> get missingDates {
    if (_missingDates is EqualUnmodifiableListView) return _missingDates;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_missingDates);
  }

  @override
  String toString() {
    return 'StreakEntity(currentStreak: $currentStreak, longestStreak: $longestStreak, totalCompletions: $totalCompletions, completionRate: $completionRate, completionDates: $completionDates, missingDates: $missingDates)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StreakEntityImpl &&
            (identical(other.currentStreak, currentStreak) ||
                other.currentStreak == currentStreak) &&
            (identical(other.longestStreak, longestStreak) ||
                other.longestStreak == longestStreak) &&
            (identical(other.totalCompletions, totalCompletions) ||
                other.totalCompletions == totalCompletions) &&
            (identical(other.completionRate, completionRate) ||
                other.completionRate == completionRate) &&
            const DeepCollectionEquality().equals(
              other._completionDates,
              _completionDates,
            ) &&
            const DeepCollectionEquality().equals(
              other._missingDates,
              _missingDates,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    currentStreak,
    longestStreak,
    totalCompletions,
    completionRate,
    const DeepCollectionEquality().hash(_completionDates),
    const DeepCollectionEquality().hash(_missingDates),
  );

  /// Create a copy of StreakEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StreakEntityImplCopyWith<_$StreakEntityImpl> get copyWith =>
      __$$StreakEntityImplCopyWithImpl<_$StreakEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StreakEntityImplToJson(this);
  }
}

abstract class _StreakEntity implements StreakEntity {
  const factory _StreakEntity({
    required final int currentStreak,
    required final int longestStreak,
    required final int totalCompletions,
    required final double completionRate,
    required final List<DateTime> completionDates,
    required final List<DateTime> missingDates,
  }) = _$StreakEntityImpl;

  factory _StreakEntity.fromJson(Map<String, dynamic> json) =
      _$StreakEntityImpl.fromJson;

  @override
  int get currentStreak;
  @override
  int get longestStreak;
  @override
  int get totalCompletions;
  @override
  double get completionRate;
  @override
  List<DateTime> get completionDates;
  @override
  List<DateTime> get missingDates;

  /// Create a copy of StreakEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StreakEntityImplCopyWith<_$StreakEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
