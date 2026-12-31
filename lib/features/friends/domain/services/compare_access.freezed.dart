// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'compare_access.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PairedAccess {

 PlaceAccess get yours; PlaceAccess get theirs;
/// Create a copy of PairedAccess
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PairedAccessCopyWith<PairedAccess> get copyWith => _$PairedAccessCopyWithImpl<PairedAccess>(this as PairedAccess, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PairedAccess;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PairedAccess&&(identical(other.yours, _this.yours) || other.yours == _this.yours)&&(identical(other.theirs, _this.theirs) || other.theirs == _this.theirs));
}


@override
int get hashCode {
  final _this = this as PairedAccess;
  return Object.hash(runtimeType,_this.yours,_this.theirs);
}

@override
String toString() {
  final _this = this as PairedAccess;
  return 'PairedAccess(yours: ${_this.yours}, theirs: ${_this.theirs})';
}


}

/// @nodoc
abstract mixin class $PairedAccessCopyWith<$Res>  {
  factory $PairedAccessCopyWith(PairedAccess value, $Res Function(PairedAccess) _then) = _$PairedAccessCopyWithImpl;
@useResult
$Res call({
 PlaceAccess yours, PlaceAccess theirs
});




}
/// @nodoc
class _$PairedAccessCopyWithImpl<$Res>
    implements $PairedAccessCopyWith<$Res> {
  _$PairedAccessCopyWithImpl(this._self, this._then);

  final PairedAccess _self;
  final $Res Function(PairedAccess) _then;

/// Create a copy of PairedAccess
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? yours = null,Object? theirs = null,}) {
  return _then(PairedAccess(
yours: null == yours ? _self.yours : yours // ignore: cast_nullable_to_non_nullable
as PlaceAccess,theirs: null == theirs ? _self.theirs : theirs // ignore: cast_nullable_to_non_nullable
as PlaceAccess,
  ));
}

}


/// Adds pattern-matching-related methods to [PairedAccess].
extension PairedAccessPatterns on PairedAccess {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PairedAccess value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PairedAccess() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PairedAccess value)  $default,){
final _that = this;
switch (_that) {
case _PairedAccess():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PairedAccess value)?  $default,){
final _that = this;
switch (_that) {
case _PairedAccess() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PlaceAccess yours,  PlaceAccess theirs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PairedAccess() when $default != null:
return $default(_that.yours,_that.theirs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PlaceAccess yours,  PlaceAccess theirs)  $default,) {final _that = this;
switch (_that) {
case _PairedAccess():
return $default(_that.yours,_that.theirs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PlaceAccess yours,  PlaceAccess theirs)?  $default,) {final _that = this;
switch (_that) {
case _PairedAccess() when $default != null:
return $default(_that.yours,_that.theirs);case _:
  return null;

}
}

}

/// @nodoc


class _PairedAccess extends PairedAccess {
  const _PairedAccess({required this.yours, required this.theirs}): super._();
  

@override final  PlaceAccess yours;
@override final  PlaceAccess theirs;

/// Create a copy of PairedAccess
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PairedAccessCopyWith<_PairedAccess> get copyWith => __$PairedAccessCopyWithImpl<_PairedAccess>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PairedAccess&&(identical(other.yours, yours) || other.yours == yours)&&(identical(other.theirs, theirs) || other.theirs == theirs));
}


@override
int get hashCode {
    return Object.hash(runtimeType,yours,theirs);
}

@override
String toString() {
    return 'PairedAccess(yours: $yours, theirs: $theirs)';
}


}

/// @nodoc
abstract mixin class _$PairedAccessCopyWith<$Res> implements $PairedAccessCopyWith<$Res> {
  factory _$PairedAccessCopyWith(_PairedAccess value, $Res Function(_PairedAccess) _then) = __$PairedAccessCopyWithImpl;
@override @useResult
$Res call({
 PlaceAccess yours, PlaceAccess theirs
});




}
/// @nodoc
class __$PairedAccessCopyWithImpl<$Res>
    implements _$PairedAccessCopyWith<$Res> {
  __$PairedAccessCopyWithImpl(this._self, this._then);

  final _PairedAccess _self;
  final $Res Function(_PairedAccess) _then;

/// Create a copy of PairedAccess
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? yours = null,Object? theirs = null,}) {
  return _then(_PairedAccess(
yours: null == yours ? _self.yours : yours // ignore: cast_nullable_to_non_nullable
as PlaceAccess,theirs: null == theirs ? _self.theirs : theirs // ignore: cast_nullable_to_non_nullable
as PlaceAccess,
  ));
}


}

/// @nodoc
mixin _$AccessComparison {

 IMap<PlaceCode, PairedAccess> get places;/// Per place the harder way in, for the globe.
 IMap<PlaceCode, AccessStatus> get harder;/// The places of each [Reach], those without an answer left out.
 IMap<Reach, IList<PlaceCode>> get byReach;/// How many places you can reach.
 int get yours;/// How many places your friend can reach.
 int get theirs;



@override
bool operator ==(Object other) {
  final _this = this as AccessComparison;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccessComparison&&(identical(other.places, _this.places) || other.places == _this.places)&&(identical(other.harder, _this.harder) || other.harder == _this.harder)&&(identical(other.byReach, _this.byReach) || other.byReach == _this.byReach)&&(identical(other.yours, _this.yours) || other.yours == _this.yours)&&(identical(other.theirs, _this.theirs) || other.theirs == _this.theirs));
}


@override
int get hashCode {
  final _this = this as AccessComparison;
  return Object.hash(runtimeType,_this.places,_this.harder,_this.byReach,_this.yours,_this.theirs);
}

@override
String toString() {
  final _this = this as AccessComparison;
  return 'AccessComparison(places: ${_this.places}, harder: ${_this.harder}, byReach: ${_this.byReach}, yours: ${_this.yours}, theirs: ${_this.theirs})';
}


}





/// @nodoc


class _AccessComparison extends AccessComparison {
  const _AccessComparison({required this.places, required this.harder, required this.byReach, required this.yours, required this.theirs}): super._();
  

@override final  IMap<PlaceCode, PairedAccess> places;
/// Per place the harder way in, for the globe.
@override final  IMap<PlaceCode, AccessStatus> harder;
/// The places of each [Reach], those without an answer left out.
@override final  IMap<Reach, IList<PlaceCode>> byReach;
/// How many places you can reach.
@override final  int yours;
/// How many places your friend can reach.
@override final  int theirs;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccessComparison&&(identical(other.places, places) || other.places == places)&&(identical(other.harder, harder) || other.harder == harder)&&(identical(other.byReach, byReach) || other.byReach == byReach)&&(identical(other.yours, yours) || other.yours == yours)&&(identical(other.theirs, theirs) || other.theirs == theirs));
}


@override
int get hashCode {
    return Object.hash(runtimeType,places,harder,byReach,yours,theirs);
}

@override
String toString() {
    return 'AccessComparison._internal(places: $places, harder: $harder, byReach: $byReach, yours: $yours, theirs: $theirs)';
}


}




// dart format on
