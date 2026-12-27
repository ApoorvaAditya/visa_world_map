// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ease_suggestions.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EaseSuggestion {

/// How easy it would be.
 AccessStatus get status; Option<Stay> get stay; NonEmptyList<Issuer> get issuers; NonEmptyList<AcceptedDocument> get accepts; RequiredValidity get validity; Option<LocalizedText> get condition;/// The document of yours that would do if it did not end so soon.
 Option<EndingDocument> get tooShort;
/// Create a copy of EaseSuggestion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EaseSuggestionCopyWith<EaseSuggestion> get copyWith => _$EaseSuggestionCopyWithImpl<EaseSuggestion>(this as EaseSuggestion, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EaseSuggestion;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EaseSuggestion&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.stay, _this.stay) || other.stay == _this.stay)&&(identical(other.issuers, _this.issuers) || other.issuers == _this.issuers)&&(identical(other.accepts, _this.accepts) || other.accepts == _this.accepts)&&(identical(other.validity, _this.validity) || other.validity == _this.validity)&&(identical(other.condition, _this.condition) || other.condition == _this.condition)&&(identical(other.tooShort, _this.tooShort) || other.tooShort == _this.tooShort));
}


@override
int get hashCode {
  final _this = this as EaseSuggestion;
  return Object.hash(runtimeType,_this.status,_this.stay,_this.issuers,_this.accepts,_this.validity,_this.condition,_this.tooShort);
}

@override
String toString() {
  final _this = this as EaseSuggestion;
  return 'EaseSuggestion(status: ${_this.status}, stay: ${_this.stay}, issuers: ${_this.issuers}, accepts: ${_this.accepts}, validity: ${_this.validity}, condition: ${_this.condition}, tooShort: ${_this.tooShort})';
}


}

/// @nodoc
abstract mixin class $EaseSuggestionCopyWith<$Res>  {
  factory $EaseSuggestionCopyWith(EaseSuggestion value, $Res Function(EaseSuggestion) _then) = _$EaseSuggestionCopyWithImpl;
@useResult
$Res call({
 AccessStatus status, Option<Stay> stay, NonEmptyList<Issuer> issuers, NonEmptyList<AcceptedDocument> accepts, RequiredValidity validity, Option<LocalizedText> condition, Option<EndingDocument> tooShort
});


$RequiredValidityCopyWith<$Res> get validity;

}
/// @nodoc
class _$EaseSuggestionCopyWithImpl<$Res>
    implements $EaseSuggestionCopyWith<$Res> {
  _$EaseSuggestionCopyWithImpl(this._self, this._then);

  final EaseSuggestion _self;
  final $Res Function(EaseSuggestion) _then;

/// Create a copy of EaseSuggestion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? stay = null,Object? issuers = null,Object? accepts = null,Object? validity = null,Object? condition = null,Object? tooShort = null,}) {
  return _then(EaseSuggestion(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AccessStatus,stay: null == stay ? _self.stay : stay // ignore: cast_nullable_to_non_nullable
as Option<Stay>,issuers: null == issuers ? _self.issuers : issuers // ignore: cast_nullable_to_non_nullable
as NonEmptyList<Issuer>,accepts: null == accepts ? _self.accepts : accepts // ignore: cast_nullable_to_non_nullable
as NonEmptyList<AcceptedDocument>,validity: null == validity ? _self.validity : validity // ignore: cast_nullable_to_non_nullable
as RequiredValidity,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as Option<LocalizedText>,tooShort: null == tooShort ? _self.tooShort : tooShort // ignore: cast_nullable_to_non_nullable
as Option<EndingDocument>,
  ));
}
/// Create a copy of EaseSuggestion
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RequiredValidityCopyWith<$Res> get validity {
  
  return $RequiredValidityCopyWith<$Res>(_self.validity, (value) {
    return _then(_self.copyWith(validity: value));
  });
}
}


/// Adds pattern-matching-related methods to [EaseSuggestion].
extension EaseSuggestionPatterns on EaseSuggestion {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EaseSuggestion value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EaseSuggestion() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EaseSuggestion value)  $default,){
final _that = this;
switch (_that) {
case _EaseSuggestion():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EaseSuggestion value)?  $default,){
final _that = this;
switch (_that) {
case _EaseSuggestion() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AccessStatus status,  Option<Stay> stay,  NonEmptyList<Issuer> issuers,  NonEmptyList<AcceptedDocument> accepts,  RequiredValidity validity,  Option<LocalizedText> condition,  Option<EndingDocument> tooShort)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EaseSuggestion() when $default != null:
return $default(_that.status,_that.stay,_that.issuers,_that.accepts,_that.validity,_that.condition,_that.tooShort);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AccessStatus status,  Option<Stay> stay,  NonEmptyList<Issuer> issuers,  NonEmptyList<AcceptedDocument> accepts,  RequiredValidity validity,  Option<LocalizedText> condition,  Option<EndingDocument> tooShort)  $default,) {final _that = this;
switch (_that) {
case _EaseSuggestion():
return $default(_that.status,_that.stay,_that.issuers,_that.accepts,_that.validity,_that.condition,_that.tooShort);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AccessStatus status,  Option<Stay> stay,  NonEmptyList<Issuer> issuers,  NonEmptyList<AcceptedDocument> accepts,  RequiredValidity validity,  Option<LocalizedText> condition,  Option<EndingDocument> tooShort)?  $default,) {final _that = this;
switch (_that) {
case _EaseSuggestion() when $default != null:
return $default(_that.status,_that.stay,_that.issuers,_that.accepts,_that.validity,_that.condition,_that.tooShort);case _:
  return null;

}
}

}

/// @nodoc


class _EaseSuggestion extends EaseSuggestion {
  const _EaseSuggestion({required this.status, required this.stay, required this.issuers, required this.accepts, required this.validity, required this.condition, required this.tooShort}): super._();
  

/// How easy it would be.
@override final  AccessStatus status;
@override final  Option<Stay> stay;
@override final  NonEmptyList<Issuer> issuers;
@override final  NonEmptyList<AcceptedDocument> accepts;
@override final  RequiredValidity validity;
@override final  Option<LocalizedText> condition;
/// The document of yours that would do if it did not end so soon.
@override final  Option<EndingDocument> tooShort;

/// Create a copy of EaseSuggestion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EaseSuggestionCopyWith<_EaseSuggestion> get copyWith => __$EaseSuggestionCopyWithImpl<_EaseSuggestion>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EaseSuggestion&&(identical(other.status, status) || other.status == status)&&(identical(other.stay, stay) || other.stay == stay)&&(identical(other.issuers, issuers) || other.issuers == issuers)&&(identical(other.accepts, accepts) || other.accepts == accepts)&&(identical(other.validity, validity) || other.validity == validity)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.tooShort, tooShort) || other.tooShort == tooShort));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,stay,issuers,accepts,validity,condition,tooShort);
}

@override
String toString() {
    return 'EaseSuggestion(status: $status, stay: $stay, issuers: $issuers, accepts: $accepts, validity: $validity, condition: $condition, tooShort: $tooShort)';
}


}

/// @nodoc
abstract mixin class _$EaseSuggestionCopyWith<$Res> implements $EaseSuggestionCopyWith<$Res> {
  factory _$EaseSuggestionCopyWith(_EaseSuggestion value, $Res Function(_EaseSuggestion) _then) = __$EaseSuggestionCopyWithImpl;
@override @useResult
$Res call({
 AccessStatus status, Option<Stay> stay, NonEmptyList<Issuer> issuers, NonEmptyList<AcceptedDocument> accepts, RequiredValidity validity, Option<LocalizedText> condition, Option<EndingDocument> tooShort
});


@override $RequiredValidityCopyWith<$Res> get validity;

}
/// @nodoc
class __$EaseSuggestionCopyWithImpl<$Res>
    implements _$EaseSuggestionCopyWith<$Res> {
  __$EaseSuggestionCopyWithImpl(this._self, this._then);

  final _EaseSuggestion _self;
  final $Res Function(_EaseSuggestion) _then;

/// Create a copy of EaseSuggestion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? stay = null,Object? issuers = null,Object? accepts = null,Object? validity = null,Object? condition = null,Object? tooShort = null,}) {
  return _then(_EaseSuggestion(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AccessStatus,stay: null == stay ? _self.stay : stay // ignore: cast_nullable_to_non_nullable
as Option<Stay>,issuers: null == issuers ? _self.issuers : issuers // ignore: cast_nullable_to_non_nullable
as NonEmptyList<Issuer>,accepts: null == accepts ? _self.accepts : accepts // ignore: cast_nullable_to_non_nullable
as NonEmptyList<AcceptedDocument>,validity: null == validity ? _self.validity : validity // ignore: cast_nullable_to_non_nullable
as RequiredValidity,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as Option<LocalizedText>,tooShort: null == tooShort ? _self.tooShort : tooShort // ignore: cast_nullable_to_non_nullable
as Option<EndingDocument>,
  ));
}

/// Create a copy of EaseSuggestion
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RequiredValidityCopyWith<$Res> get validity {
  
  return $RequiredValidityCopyWith<$Res>(_self.validity, (value) {
    return _then(_self.copyWith(validity: value));
  });
}
}

// dart format on
