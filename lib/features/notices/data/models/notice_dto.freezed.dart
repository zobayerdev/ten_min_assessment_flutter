// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

NoticeDto _$NoticeDtoFromJson(Map<String, dynamic> json) {
  return _NoticeDto.fromJson(json);
}

/// @nodoc
mixin _$NoticeDto {
  String get id => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  @JsonKey(name: 'title_en')
  String get titleEn => throw _privateConstructorUsedError;
  @JsonKey(name: 'title_bn')
  String get titleBn => throw _privateConstructorUsedError;
  @JsonKey(name: 'body_en')
  String get bodyEn => throw _privateConstructorUsedError;
  @JsonKey(name: 'body_bn')
  String get bodyBn => throw _privateConstructorUsedError;
  @JsonKey(name: 'published_at')
  String get publishedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_read')
  bool get isRead => throw _privateConstructorUsedError;
  @JsonKey(name: 'attachment_url')
  String? get attachmentUrl => throw _privateConstructorUsedError;

  /// Serializes this NoticeDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NoticeDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NoticeDtoCopyWith<NoticeDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NoticeDtoCopyWith<$Res> {
  factory $NoticeDtoCopyWith(NoticeDto value, $Res Function(NoticeDto) then) =
      _$NoticeDtoCopyWithImpl<$Res, NoticeDto>;
  @useResult
  $Res call(
      {String id,
      String category,
      @JsonKey(name: 'title_en') String titleEn,
      @JsonKey(name: 'title_bn') String titleBn,
      @JsonKey(name: 'body_en') String bodyEn,
      @JsonKey(name: 'body_bn') String bodyBn,
      @JsonKey(name: 'published_at') String publishedAt,
      @JsonKey(name: 'is_read') bool isRead,
      @JsonKey(name: 'attachment_url') String? attachmentUrl});
}

/// @nodoc
class _$NoticeDtoCopyWithImpl<$Res, $Val extends NoticeDto>
    implements $NoticeDtoCopyWith<$Res> {
  _$NoticeDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NoticeDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? category = null,
    Object? titleEn = null,
    Object? titleBn = null,
    Object? bodyEn = null,
    Object? bodyBn = null,
    Object? publishedAt = null,
    Object? isRead = null,
    Object? attachmentUrl = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      titleEn: null == titleEn
          ? _value.titleEn
          : titleEn // ignore: cast_nullable_to_non_nullable
              as String,
      titleBn: null == titleBn
          ? _value.titleBn
          : titleBn // ignore: cast_nullable_to_non_nullable
              as String,
      bodyEn: null == bodyEn
          ? _value.bodyEn
          : bodyEn // ignore: cast_nullable_to_non_nullable
              as String,
      bodyBn: null == bodyBn
          ? _value.bodyBn
          : bodyBn // ignore: cast_nullable_to_non_nullable
              as String,
      publishedAt: null == publishedAt
          ? _value.publishedAt
          : publishedAt // ignore: cast_nullable_to_non_nullable
              as String,
      isRead: null == isRead
          ? _value.isRead
          : isRead // ignore: cast_nullable_to_non_nullable
              as bool,
      attachmentUrl: freezed == attachmentUrl
          ? _value.attachmentUrl
          : attachmentUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NoticeDtoImplCopyWith<$Res>
    implements $NoticeDtoCopyWith<$Res> {
  factory _$$NoticeDtoImplCopyWith(
          _$NoticeDtoImpl value, $Res Function(_$NoticeDtoImpl) then) =
      __$$NoticeDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String category,
      @JsonKey(name: 'title_en') String titleEn,
      @JsonKey(name: 'title_bn') String titleBn,
      @JsonKey(name: 'body_en') String bodyEn,
      @JsonKey(name: 'body_bn') String bodyBn,
      @JsonKey(name: 'published_at') String publishedAt,
      @JsonKey(name: 'is_read') bool isRead,
      @JsonKey(name: 'attachment_url') String? attachmentUrl});
}

/// @nodoc
class __$$NoticeDtoImplCopyWithImpl<$Res>
    extends _$NoticeDtoCopyWithImpl<$Res, _$NoticeDtoImpl>
    implements _$$NoticeDtoImplCopyWith<$Res> {
  __$$NoticeDtoImplCopyWithImpl(
      _$NoticeDtoImpl _value, $Res Function(_$NoticeDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of NoticeDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? category = null,
    Object? titleEn = null,
    Object? titleBn = null,
    Object? bodyEn = null,
    Object? bodyBn = null,
    Object? publishedAt = null,
    Object? isRead = null,
    Object? attachmentUrl = freezed,
  }) {
    return _then(_$NoticeDtoImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      titleEn: null == titleEn
          ? _value.titleEn
          : titleEn // ignore: cast_nullable_to_non_nullable
              as String,
      titleBn: null == titleBn
          ? _value.titleBn
          : titleBn // ignore: cast_nullable_to_non_nullable
              as String,
      bodyEn: null == bodyEn
          ? _value.bodyEn
          : bodyEn // ignore: cast_nullable_to_non_nullable
              as String,
      bodyBn: null == bodyBn
          ? _value.bodyBn
          : bodyBn // ignore: cast_nullable_to_non_nullable
              as String,
      publishedAt: null == publishedAt
          ? _value.publishedAt
          : publishedAt // ignore: cast_nullable_to_non_nullable
              as String,
      isRead: null == isRead
          ? _value.isRead
          : isRead // ignore: cast_nullable_to_non_nullable
              as bool,
      attachmentUrl: freezed == attachmentUrl
          ? _value.attachmentUrl
          : attachmentUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$NoticeDtoImpl extends _NoticeDto {
  const _$NoticeDtoImpl(
      {required this.id,
      required this.category,
      @JsonKey(name: 'title_en') required this.titleEn,
      @JsonKey(name: 'title_bn') required this.titleBn,
      @JsonKey(name: 'body_en') required this.bodyEn,
      @JsonKey(name: 'body_bn') required this.bodyBn,
      @JsonKey(name: 'published_at') required this.publishedAt,
      @JsonKey(name: 'is_read') required this.isRead,
      @JsonKey(name: 'attachment_url') this.attachmentUrl})
      : super._();

  factory _$NoticeDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$NoticeDtoImplFromJson(json);

  @override
  final String id;
  @override
  final String category;
  @override
  @JsonKey(name: 'title_en')
  final String titleEn;
  @override
  @JsonKey(name: 'title_bn')
  final String titleBn;
  @override
  @JsonKey(name: 'body_en')
  final String bodyEn;
  @override
  @JsonKey(name: 'body_bn')
  final String bodyBn;
  @override
  @JsonKey(name: 'published_at')
  final String publishedAt;
  @override
  @JsonKey(name: 'is_read')
  final bool isRead;
  @override
  @JsonKey(name: 'attachment_url')
  final String? attachmentUrl;

  @override
  String toString() {
    return 'NoticeDto(id: $id, category: $category, titleEn: $titleEn, titleBn: $titleBn, bodyEn: $bodyEn, bodyBn: $bodyBn, publishedAt: $publishedAt, isRead: $isRead, attachmentUrl: $attachmentUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NoticeDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.titleEn, titleEn) || other.titleEn == titleEn) &&
            (identical(other.titleBn, titleBn) || other.titleBn == titleBn) &&
            (identical(other.bodyEn, bodyEn) || other.bodyEn == bodyEn) &&
            (identical(other.bodyBn, bodyBn) || other.bodyBn == bodyBn) &&
            (identical(other.publishedAt, publishedAt) ||
                other.publishedAt == publishedAt) &&
            (identical(other.isRead, isRead) || other.isRead == isRead) &&
            (identical(other.attachmentUrl, attachmentUrl) ||
                other.attachmentUrl == attachmentUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, category, titleEn, titleBn,
      bodyEn, bodyBn, publishedAt, isRead, attachmentUrl);

  /// Create a copy of NoticeDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NoticeDtoImplCopyWith<_$NoticeDtoImpl> get copyWith =>
      __$$NoticeDtoImplCopyWithImpl<_$NoticeDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NoticeDtoImplToJson(
      this,
    );
  }
}

abstract class _NoticeDto extends NoticeDto {
  const factory _NoticeDto(
          {required final String id,
          required final String category,
          @JsonKey(name: 'title_en') required final String titleEn,
          @JsonKey(name: 'title_bn') required final String titleBn,
          @JsonKey(name: 'body_en') required final String bodyEn,
          @JsonKey(name: 'body_bn') required final String bodyBn,
          @JsonKey(name: 'published_at') required final String publishedAt,
          @JsonKey(name: 'is_read') required final bool isRead,
          @JsonKey(name: 'attachment_url') final String? attachmentUrl}) =
      _$NoticeDtoImpl;
  const _NoticeDto._() : super._();

  factory _NoticeDto.fromJson(Map<String, dynamic> json) =
      _$NoticeDtoImpl.fromJson;

  @override
  String get id;
  @override
  String get category;
  @override
  @JsonKey(name: 'title_en')
  String get titleEn;
  @override
  @JsonKey(name: 'title_bn')
  String get titleBn;
  @override
  @JsonKey(name: 'body_en')
  String get bodyEn;
  @override
  @JsonKey(name: 'body_bn')
  String get bodyBn;
  @override
  @JsonKey(name: 'published_at')
  String get publishedAt;
  @override
  @JsonKey(name: 'is_read')
  bool get isRead;
  @override
  @JsonKey(name: 'attachment_url')
  String? get attachmentUrl;

  /// Create a copy of NoticeDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NoticeDtoImplCopyWith<_$NoticeDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
