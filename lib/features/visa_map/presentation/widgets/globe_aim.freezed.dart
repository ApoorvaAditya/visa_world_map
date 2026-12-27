// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'globe_aim.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GlobeAim {

 GeoPoint get center;/// How many degrees fit; `None` for the whole globe.
 Option<double> get span;
/// Create a copy of GlobeAim
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GlobeAimCopyWith<GlobeAim> get copyWith => _$GlobeAimCopyWithImpl<GlobeAim>(this as GlobeAim, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GlobeAim;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GlobeAim&&(identical(other.center, _this.center) || other.center == _this.center)&&(identical(other.span, _this.span) || other.span == _this.span));
}


@override
int get hashCode {
  final _this = this as GlobeAim;
  return Object.hash(runtimeType,_this.center,_this.span);
}

@override
String toString() {
  final _this = this as GlobeAim;
  return 'GlobeAim(center: ${_this.center}, span: ${_this.span})';
}


}

/// @nodoc
abstract mixin class $GlobeAimCopyWith<$Res>  {
  factory $GlobeAimCopyWith(GlobeAim value, $Res Function(GlobeAim) _then) = _$GlobeAimCopyWithImpl;
@useResult
$Res call({
 GeoPoint center, Option<double> span
});




}
/// @nodoc
class _$GlobeAimCopyWithImpl<$Res>
    implements $GlobeAimCopyWith<$Res> {
  _$GlobeAimCopyWithImpl(this._self, this._then);

  final GlobeAim _self;
  final $Res Function(GlobeAim) _then;

/// Create a copy of GlobeAim
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? center = null,Object? span = null,}) {
  return _then(GlobeAim(
center: null == center ? _self.center : center // ignore: cast_nullable_to_non_nullable
as GeoPoint,span: null == span ? _self.span : span // ignore: cast_nullable_to_non_nullable
as Option<double>,
  ));
}

}


/// Adds pattern-matching-related methods to [GlobeAim].
extension GlobeAimPatterns on GlobeAim {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GlobeAim value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GlobeAim() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GlobeAim value)  $default,){
final _that = this;
switch (_that) {
case _GlobeAim():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GlobeAim value)?  $default,){
final _that = this;
switch (_that) {
case _GlobeAim() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( GeoPoint center,  Option<double> span)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GlobeAim() when $default != null:
return $default(_that.center,_that.span);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( GeoPoint center,  Option<double> span)  $default,) {final _that = this;
switch (_that) {
case _GlobeAim():
return $default(_that.center,_that.span);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( GeoPoint center,  Option<double> span)?  $default,) {final _that = this;
switch (_that) {
case _GlobeAim() when $default != null:
return $default(_that.center,_that.span);case _:
  return null;

}
}

}

/// @nodoc


class _GlobeAim implements GlobeAim {
  const _GlobeAim({required this.center, required this.span});
  

@override final  GeoPoint center;
/// How many degrees fit; `None` for the whole globe.
@override final  Option<double> span;

/// Create a copy of GlobeAim
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GlobeAimCopyWith<_GlobeAim> get copyWith => __$GlobeAimCopyWithImpl<_GlobeAim>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GlobeAim&&(identical(other.center, center) || other.center == center)&&(identical(other.span, span) || other.span == span));
}


@override
int get hashCode {
    return Object.hash(runtimeType,center,span);
}

@override
String toString() {
    return 'GlobeAim(center: $center, span: $span)';
}


}

/// @nodoc
abstract mixin class _$GlobeAimCopyWith<$Res> implements $GlobeAimCopyWith<$Res> {
  factory _$GlobeAimCopyWith(_GlobeAim value, $Res Function(_GlobeAim) _then) = __$GlobeAimCopyWithImpl;
@override @useResult
$Res call({
 GeoPoint center, Option<double> span
});




}
/// @nodoc
class __$GlobeAimCopyWithImpl<$Res>
    implements _$GlobeAimCopyWith<$Res> {
  __$GlobeAimCopyWithImpl(this._self, this._then);

  final _GlobeAim _self;
  final $Res Function(_GlobeAim) _then;

/// Create a copy of GlobeAim
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? center = null,Object? span = null,}) {
  return _then(_GlobeAim(
center: null == center ? _self.center : center // ignore: cast_nullable_to_non_nullable
as GeoPoint,span: null == span ? _self.span : span // ignore: cast_nullable_to_non_nullable
as Option<double>,
  ));
}


}

// dart format on
