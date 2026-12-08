// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notices_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$NoticeFeedbackEvent {
  NoticeFeedbackType get type => throw _privateConstructorUsedError;
  String? get noticeId => throw _privateConstructorUsedError;
  int get timestamp => throw _privateConstructorUsedError;

  /// Create a copy of NoticeFeedbackEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NoticeFeedbackEventCopyWith<NoticeFeedbackEvent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NoticeFeedbackEventCopyWith<$Res> {
  factory $NoticeFeedbackEventCopyWith(
          NoticeFeedbackEvent value, $Res Function(NoticeFeedbackEvent) then) =
      _$NoticeFeedbackEventCopyWithImpl<$Res, NoticeFeedbackEvent>;
  @useResult
  $Res call({NoticeFeedbackType type, String? noticeId, int timestamp});
}

/// @nodoc
class _$NoticeFeedbackEventCopyWithImpl<$Res, $Val extends NoticeFeedbackEvent>
    implements $NoticeFeedbackEventCopyWith<$Res> {
  _$NoticeFeedbackEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NoticeFeedbackEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? noticeId = freezed,
    Object? timestamp = null,
  }) {
    return _then(_value.copyWith(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as NoticeFeedbackType,
      noticeId: freezed == noticeId
          ? _value.noticeId
          : noticeId // ignore: cast_nullable_to_non_nullable
              as String?,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NoticeFeedbackEventImplCopyWith<$Res>
    implements $NoticeFeedbackEventCopyWith<$Res> {
  factory _$$NoticeFeedbackEventImplCopyWith(_$NoticeFeedbackEventImpl value,
          $Res Function(_$NoticeFeedbackEventImpl) then) =
      __$$NoticeFeedbackEventImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({NoticeFeedbackType type, String? noticeId, int timestamp});
}

/// @nodoc
class __$$NoticeFeedbackEventImplCopyWithImpl<$Res>
    extends _$NoticeFeedbackEventCopyWithImpl<$Res, _$NoticeFeedbackEventImpl>
    implements _$$NoticeFeedbackEventImplCopyWith<$Res> {
  __$$NoticeFeedbackEventImplCopyWithImpl(_$NoticeFeedbackEventImpl _value,
      $Res Function(_$NoticeFeedbackEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of NoticeFeedbackEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? noticeId = freezed,
    Object? timestamp = null,
  }) {
    return _then(_$NoticeFeedbackEventImpl(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as NoticeFeedbackType,
      noticeId: freezed == noticeId
          ? _value.noticeId
          : noticeId // ignore: cast_nullable_to_non_nullable
              as String?,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$NoticeFeedbackEventImpl implements _NoticeFeedbackEvent {
  const _$NoticeFeedbackEventImpl(
      {required this.type, this.noticeId, required this.timestamp});

  @override
  final NoticeFeedbackType type;
  @override
  final String? noticeId;
  @override
  final int timestamp;

  @override
  String toString() {
    return 'NoticeFeedbackEvent(type: $type, noticeId: $noticeId, timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NoticeFeedbackEventImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.noticeId, noticeId) ||
                other.noticeId == noticeId) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @override
  int get hashCode => Object.hash(runtimeType, type, noticeId, timestamp);

  /// Create a copy of NoticeFeedbackEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NoticeFeedbackEventImplCopyWith<_$NoticeFeedbackEventImpl> get copyWith =>
      __$$NoticeFeedbackEventImplCopyWithImpl<_$NoticeFeedbackEventImpl>(
          this, _$identity);
}

abstract class _NoticeFeedbackEvent implements NoticeFeedbackEvent {
  const factory _NoticeFeedbackEvent(
      {required final NoticeFeedbackType type,
      final String? noticeId,
      required final int timestamp}) = _$NoticeFeedbackEventImpl;

  @override
  NoticeFeedbackType get type;
  @override
  String? get noticeId;
  @override
  int get timestamp;

  /// Create a copy of NoticeFeedbackEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NoticeFeedbackEventImplCopyWith<_$NoticeFeedbackEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$NoticesViewState {
  List<Notice> get notices => throw _privateConstructorUsedError;
  ReadFilter get readFilter => throw _privateConstructorUsedError;
  NoticeCategory? get selectedCategory => throw _privateConstructorUsedError;
  Set<String> get expandedIds => throw _privateConstructorUsedError;
  Set<String> get inFlightIds => throw _privateConstructorUsedError;
  bool get isMarkingAll => throw _privateConstructorUsedError;
  bool get failNextArmed => throw _privateConstructorUsedError;
  NoticeFeedbackEvent? get feedbackEvent => throw _privateConstructorUsedError;

  /// Create a copy of NoticesViewState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NoticesViewStateCopyWith<NoticesViewState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NoticesViewStateCopyWith<$Res> {
  factory $NoticesViewStateCopyWith(
          NoticesViewState value, $Res Function(NoticesViewState) then) =
      _$NoticesViewStateCopyWithImpl<$Res, NoticesViewState>;
  @useResult
  $Res call(
      {List<Notice> notices,
      ReadFilter readFilter,
      NoticeCategory? selectedCategory,
      Set<String> expandedIds,
      Set<String> inFlightIds,
      bool isMarkingAll,
      bool failNextArmed,
      NoticeFeedbackEvent? feedbackEvent});

  $NoticeFeedbackEventCopyWith<$Res>? get feedbackEvent;
}

/// @nodoc
class _$NoticesViewStateCopyWithImpl<$Res, $Val extends NoticesViewState>
    implements $NoticesViewStateCopyWith<$Res> {
  _$NoticesViewStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NoticesViewState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? notices = null,
    Object? readFilter = null,
    Object? selectedCategory = freezed,
    Object? expandedIds = null,
    Object? inFlightIds = null,
    Object? isMarkingAll = null,
    Object? failNextArmed = null,
    Object? feedbackEvent = freezed,
  }) {
    return _then(_value.copyWith(
      notices: null == notices
          ? _value.notices
          : notices // ignore: cast_nullable_to_non_nullable
              as List<Notice>,
      readFilter: null == readFilter
          ? _value.readFilter
          : readFilter // ignore: cast_nullable_to_non_nullable
              as ReadFilter,
      selectedCategory: freezed == selectedCategory
          ? _value.selectedCategory
          : selectedCategory // ignore: cast_nullable_to_non_nullable
              as NoticeCategory?,
      expandedIds: null == expandedIds
          ? _value.expandedIds
          : expandedIds // ignore: cast_nullable_to_non_nullable
              as Set<String>,
      inFlightIds: null == inFlightIds
          ? _value.inFlightIds
          : inFlightIds // ignore: cast_nullable_to_non_nullable
              as Set<String>,
      isMarkingAll: null == isMarkingAll
          ? _value.isMarkingAll
          : isMarkingAll // ignore: cast_nullable_to_non_nullable
              as bool,
      failNextArmed: null == failNextArmed
          ? _value.failNextArmed
          : failNextArmed // ignore: cast_nullable_to_non_nullable
              as bool,
      feedbackEvent: freezed == feedbackEvent
          ? _value.feedbackEvent
          : feedbackEvent // ignore: cast_nullable_to_non_nullable
              as NoticeFeedbackEvent?,
    ) as $Val);
  }

  /// Create a copy of NoticesViewState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NoticeFeedbackEventCopyWith<$Res>? get feedbackEvent {
    if (_value.feedbackEvent == null) {
      return null;
    }

    return $NoticeFeedbackEventCopyWith<$Res>(_value.feedbackEvent!, (value) {
      return _then(_value.copyWith(feedbackEvent: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$NoticesViewStateImplCopyWith<$Res>
    implements $NoticesViewStateCopyWith<$Res> {
  factory _$$NoticesViewStateImplCopyWith(_$NoticesViewStateImpl value,
          $Res Function(_$NoticesViewStateImpl) then) =
      __$$NoticesViewStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<Notice> notices,
      ReadFilter readFilter,
      NoticeCategory? selectedCategory,
      Set<String> expandedIds,
      Set<String> inFlightIds,
      bool isMarkingAll,
      bool failNextArmed,
      NoticeFeedbackEvent? feedbackEvent});

  @override
  $NoticeFeedbackEventCopyWith<$Res>? get feedbackEvent;
}

/// @nodoc
class __$$NoticesViewStateImplCopyWithImpl<$Res>
    extends _$NoticesViewStateCopyWithImpl<$Res, _$NoticesViewStateImpl>
    implements _$$NoticesViewStateImplCopyWith<$Res> {
  __$$NoticesViewStateImplCopyWithImpl(_$NoticesViewStateImpl _value,
      $Res Function(_$NoticesViewStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of NoticesViewState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? notices = null,
    Object? readFilter = null,
    Object? selectedCategory = freezed,
    Object? expandedIds = null,
    Object? inFlightIds = null,
    Object? isMarkingAll = null,
    Object? failNextArmed = null,
    Object? feedbackEvent = freezed,
  }) {
    return _then(_$NoticesViewStateImpl(
      notices: null == notices
          ? _value._notices
          : notices // ignore: cast_nullable_to_non_nullable
              as List<Notice>,
      readFilter: null == readFilter
          ? _value.readFilter
          : readFilter // ignore: cast_nullable_to_non_nullable
              as ReadFilter,
      selectedCategory: freezed == selectedCategory
          ? _value.selectedCategory
          : selectedCategory // ignore: cast_nullable_to_non_nullable
              as NoticeCategory?,
      expandedIds: null == expandedIds
          ? _value._expandedIds
          : expandedIds // ignore: cast_nullable_to_non_nullable
              as Set<String>,
      inFlightIds: null == inFlightIds
          ? _value._inFlightIds
          : inFlightIds // ignore: cast_nullable_to_non_nullable
              as Set<String>,
      isMarkingAll: null == isMarkingAll
          ? _value.isMarkingAll
          : isMarkingAll // ignore: cast_nullable_to_non_nullable
              as bool,
      failNextArmed: null == failNextArmed
          ? _value.failNextArmed
          : failNextArmed // ignore: cast_nullable_to_non_nullable
              as bool,
      feedbackEvent: freezed == feedbackEvent
          ? _value.feedbackEvent
          : feedbackEvent // ignore: cast_nullable_to_non_nullable
              as NoticeFeedbackEvent?,
    ));
  }
}

/// @nodoc

class _$NoticesViewStateImpl extends _NoticesViewState {
  const _$NoticesViewStateImpl(
      {final List<Notice> notices = const [],
      this.readFilter = ReadFilter.all,
      this.selectedCategory,
      final Set<String> expandedIds = const {},
      final Set<String> inFlightIds = const {},
      this.isMarkingAll = false,
      this.failNextArmed = false,
      this.feedbackEvent})
      : _notices = notices,
        _expandedIds = expandedIds,
        _inFlightIds = inFlightIds,
        super._();

  final List<Notice> _notices;
  @override
  @JsonKey()
  List<Notice> get notices {
    if (_notices is EqualUnmodifiableListView) return _notices;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_notices);
  }

  @override
  @JsonKey()
  final ReadFilter readFilter;
  @override
  final NoticeCategory? selectedCategory;
  final Set<String> _expandedIds;
  @override
  @JsonKey()
  Set<String> get expandedIds {
    if (_expandedIds is EqualUnmodifiableSetView) return _expandedIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_expandedIds);
  }

  final Set<String> _inFlightIds;
  @override
  @JsonKey()
  Set<String> get inFlightIds {
    if (_inFlightIds is EqualUnmodifiableSetView) return _inFlightIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_inFlightIds);
  }

  @override
  @JsonKey()
  final bool isMarkingAll;
  @override
  @JsonKey()
  final bool failNextArmed;
  @override
  final NoticeFeedbackEvent? feedbackEvent;

  @override
  String toString() {
    return 'NoticesViewState(notices: $notices, readFilter: $readFilter, selectedCategory: $selectedCategory, expandedIds: $expandedIds, inFlightIds: $inFlightIds, isMarkingAll: $isMarkingAll, failNextArmed: $failNextArmed, feedbackEvent: $feedbackEvent)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NoticesViewStateImpl &&
            const DeepCollectionEquality().equals(other._notices, _notices) &&
            (identical(other.readFilter, readFilter) ||
                other.readFilter == readFilter) &&
            (identical(other.selectedCategory, selectedCategory) ||
                other.selectedCategory == selectedCategory) &&
            const DeepCollectionEquality()
                .equals(other._expandedIds, _expandedIds) &&
            const DeepCollectionEquality()
                .equals(other._inFlightIds, _inFlightIds) &&
            (identical(other.isMarkingAll, isMarkingAll) ||
                other.isMarkingAll == isMarkingAll) &&
            (identical(other.failNextArmed, failNextArmed) ||
                other.failNextArmed == failNextArmed) &&
            (identical(other.feedbackEvent, feedbackEvent) ||
                other.feedbackEvent == feedbackEvent));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_notices),
      readFilter,
      selectedCategory,
      const DeepCollectionEquality().hash(_expandedIds),
      const DeepCollectionEquality().hash(_inFlightIds),
      isMarkingAll,
      failNextArmed,
      feedbackEvent);

  /// Create a copy of NoticesViewState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NoticesViewStateImplCopyWith<_$NoticesViewStateImpl> get copyWith =>
      __$$NoticesViewStateImplCopyWithImpl<_$NoticesViewStateImpl>(
          this, _$identity);
}

abstract class _NoticesViewState extends NoticesViewState {
  const factory _NoticesViewState(
      {final List<Notice> notices,
      final ReadFilter readFilter,
      final NoticeCategory? selectedCategory,
      final Set<String> expandedIds,
      final Set<String> inFlightIds,
      final bool isMarkingAll,
      final bool failNextArmed,
      final NoticeFeedbackEvent? feedbackEvent}) = _$NoticesViewStateImpl;
  const _NoticesViewState._() : super._();

  @override
  List<Notice> get notices;
  @override
  ReadFilter get readFilter;
  @override
  NoticeCategory? get selectedCategory;
  @override
  Set<String> get expandedIds;
  @override
  Set<String> get inFlightIds;
  @override
  bool get isMarkingAll;
  @override
  bool get failNextArmed;
  @override
  NoticeFeedbackEvent? get feedbackEvent;

  /// Create a copy of NoticesViewState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NoticesViewStateImplCopyWith<_$NoticesViewStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
