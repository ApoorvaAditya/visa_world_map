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
 AccessStatus get status; Option<Stay> get stay; List<Issuer> get issuers; Set<AcceptedDocument> get accepts; Option<CalendarPeriod> get minValidity; Option<LocalizedText> get condition;
/// Create a copy of EaseSuggestion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EaseSuggestionCopyWith<EaseSuggestion> get copyWith => _$EaseSuggestionCopyWithImpl<EaseSuggestion>(this as EaseSuggestion, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EaseSuggestion;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EaseSuggestion&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.stay, _this.stay) || other.stay == _this.stay)&&const DeepCollectionEquality().equals(other.issuers, _this.issuers)&&const DeepCollectionEquality().equals(other.accepts, _this.accepts)&&(identical(other.minValidity, _this.minValidity) || other.minValidity == _this.minValidity)&&(identical(other.condition, _this.condition) || other.condition == _this.condition));
}


@override
int get hashCode {
  final _this = this as EaseSuggestion;
  return Object.hash(runtimeType,_this.status,_this.stay,const DeepCollectionEquality().hash(_this.issuers),const DeepCollectionEquality().hash(_this.accepts),_this.minValidity,_this.condition);
}

@override
String toString() {
  final _this = this as EaseSuggestion;
  return 'EaseSuggestion(status: ${_this.status}, stay: ${_this.stay}, issuers: ${_this.issuers}, accepts: ${_this.accepts}, minValidity: ${_this.minValidity}, condition: ${_this.condition})';
}


}

/// @nodoc
abstract mixin class $EaseSuggestionCopyWith<$Res>  {
  factory $EaseSuggestionCopyWith(EaseSuggestion value, $Res Function(EaseSuggestion) _then) = _$EaseSuggestionCopyWithImpl;
@useResult
$Res call({
 AccessStatus status, Option<Stay> stay, List<Issuer> issuers, Set<AcceptedDocument> accepts, Option<CalendarPeriod> minValidity, Option<LocalizedText> condition
});




}
/// @nodoc
class _$EaseSuggestionCopyWithImpl<$Res>
    implements $EaseSuggestionCopyWith<$Res> {
  _$EaseSuggestionCopyWithImpl(this._self, this._then);

  final EaseSuggestion _self;
  final $Res Function(EaseSuggestion) _then;

/// Create a copy of EaseSuggestion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? stay = null,Object? issuers = null,Object? accepts = null,Object? minValidity = null,Object? condition = null,}) {
  return _then(EaseSuggestion(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AccessStatus,stay: null == stay ? _self.stay : stay // ignore: cast_nullable_to_non_nullable
as Option<Stay>,issuers: null == issuers ? _self.issuers : issuers // ignore: cast_nullable_to_non_nullable
as List<Issuer>,accepts: null == accepts ? _self.accepts : accepts // ignore: cast_nullable_to_non_nullable
as Set<AcceptedDocument>,minValidity: null == minValidity ? _self.minValidity : minValidity // ignore: cast_nullable_to_non_nullable
as Option<CalendarPeriod>,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as Option<LocalizedText>,
  ));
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AccessStatus status,  Option<Stay> stay,  List<Issuer> issuers,  Set<AcceptedDocument> accepts,  Option<CalendarPeriod> minValidity,  Option<LocalizedText> condition)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EaseSuggestion() when $default != null:
return $default(_that.status,_that.stay,_that.issuers,_that.accepts,_that.minValidity,_that.condition);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AccessStatus status,  Option<Stay> stay,  List<Issuer> issuers,  Set<AcceptedDocument> accepts,  Option<CalendarPeriod> minValidity,  Option<LocalizedText> condition)  $default,) {final _that = this;
switch (_that) {
case _EaseSuggestion():
return $default(_that.status,_that.stay,_that.issuers,_that.accepts,_that.minValidity,_that.condition);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AccessStatus status,  Option<Stay> stay,  List<Issuer> issuers,  Set<AcceptedDocument> accepts,  Option<CalendarPeriod> minValidity,  Option<LocalizedText> condition)?  $default,) {final _that = this;
switch (_that) {
case _EaseSuggestion() when $default != null:
return $default(_that.status,_that.stay,_that.issuers,_that.accepts,_that.minValidity,_that.condition);case _:
  return null;

}
}

}

/// @nodoc


class _EaseSuggestion implements EaseSuggestion {
  const _EaseSuggestion({required this.status, required this.stay, required  List<Issuer> issuers, required  Set<AcceptedDocument> accepts, required this.minValidity, required this.condition}): _issuers = issuers,_accepts = accepts;
  

/// How easy it would be.
@override final  AccessStatus status;
@override final  Option<Stay> stay;
 final  List<Issuer> _issuers;
@override List<Issuer> get issuers {
  if (_issuers is EqualUnmodifiableListView) return _issuers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_issuers);
}

 final  Set<AcceptedDocument> _accepts;
@override Set<AcceptedDocument> get accepts {
  if (_accepts is EqualUnmodifiableSetView) return _accepts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_accepts);
}

@override final  Option<CalendarPeriod> minValidity;
@override final  Option<LocalizedText> condition;

/// Create a copy of EaseSuggestion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EaseSuggestionCopyWith<_EaseSuggestion> get copyWith => __$EaseSuggestionCopyWithImpl<_EaseSuggestion>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EaseSuggestion&&(identical(other.status, status) || other.status == status)&&(identical(other.stay, stay) || other.stay == stay)&&const DeepCollectionEquality().equals(other.issuers, _issuers)&&const DeepCollectionEquality().equals(other.accepts, _accepts)&&(identical(other.minValidity, minValidity) || other.minValidity == minValidity)&&(identical(other.condition, condition) || other.condition == condition));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,stay,const DeepCollectionEquality().hash(_issuers),const DeepCollectionEquality().hash(_accepts),minValidity,condition);
}

@override
String toString() {
    return 'EaseSuggestion(status: $status, stay: $stay, issuers: $issuers, accepts: $accepts, minValidity: $minValidity, condition: $condition)';
}


}

/// @nodoc
abstract mixin class _$EaseSuggestionCopyWith<$Res> implements $EaseSuggestionCopyWith<$Res> {
  factory _$EaseSuggestionCopyWith(_EaseSuggestion value, $Res Function(_EaseSuggestion) _then) = __$EaseSuggestionCopyWithImpl;
@override @useResult
$Res call({
 AccessStatus status, Option<Stay> stay, List<Issuer> issuers, Set<AcceptedDocument> accepts, Option<CalendarPeriod> minValidity, Option<LocalizedText> condition
});




}
/// @nodoc
class __$EaseSuggestionCopyWithImpl<$Res>
    implements _$EaseSuggestionCopyWith<$Res> {
  __$EaseSuggestionCopyWithImpl(this._self, this._then);

  final _EaseSuggestion _self;
  final $Res Function(_EaseSuggestion) _then;

/// Create a copy of EaseSuggestion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? stay = null,Object? issuers = null,Object? accepts = null,Object? minValidity = null,Object? condition = null,}) {
  return _then(_EaseSuggestion(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AccessStatus,stay: null == stay ? _self.stay : stay // ignore: cast_nullable_to_non_nullable
as Option<Stay>,issuers: null == issuers ? _self._issuers : issuers // ignore: cast_nullable_to_non_nullable
as List<Issuer>,accepts: null == accepts ? _self._accepts : accepts // ignore: cast_nullable_to_non_nullable
as Set<AcceptedDocument>,minValidity: null == minValidity ? _self.minValidity : minValidity // ignore: cast_nullable_to_non_nullable
as Option<CalendarPeriod>,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as Option<LocalizedText>,
  ));
}


}

// dart format on
