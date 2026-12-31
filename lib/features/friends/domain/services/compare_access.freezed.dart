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
mixin _$GroupAccess {

 NonEmptyList<PlaceAccess> get each;
/// Create a copy of GroupAccess
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupAccessCopyWith<GroupAccess> get copyWith => _$GroupAccessCopyWithImpl<GroupAccess>(this as GroupAccess, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GroupAccess;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupAccess&&(identical(other.each, _this.each) || other.each == _this.each));
}


@override
int get hashCode {
  final _this = this as GroupAccess;
  return Object.hash(runtimeType,_this.each);
}

@override
String toString() {
  final _this = this as GroupAccess;
  return 'GroupAccess(each: ${_this.each})';
}


}

/// @nodoc
abstract mixin class $GroupAccessCopyWith<$Res>  {
  factory $GroupAccessCopyWith(GroupAccess value, $Res Function(GroupAccess) _then) = _$GroupAccessCopyWithImpl;
@useResult
$Res call({
 NonEmptyList<PlaceAccess> each
});




}
/// @nodoc
class _$GroupAccessCopyWithImpl<$Res>
    implements $GroupAccessCopyWith<$Res> {
  _$GroupAccessCopyWithImpl(this._self, this._then);

  final GroupAccess _self;
  final $Res Function(GroupAccess) _then;

/// Create a copy of GroupAccess
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? each = null,}) {
  return _then(GroupAccess(
null == each ? _self.each : each // ignore: cast_nullable_to_non_nullable
as NonEmptyList<PlaceAccess>,
  ));
}

}


/// Adds pattern-matching-related methods to [GroupAccess].
extension GroupAccessPatterns on GroupAccess {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GroupAccess value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GroupAccess() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GroupAccess value)  $default,){
final _that = this;
switch (_that) {
case _GroupAccess():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GroupAccess value)?  $default,){
final _that = this;
switch (_that) {
case _GroupAccess() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NonEmptyList<PlaceAccess> each)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GroupAccess() when $default != null:
return $default(_that.each);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NonEmptyList<PlaceAccess> each)  $default,) {final _that = this;
switch (_that) {
case _GroupAccess():
return $default(_that.each);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NonEmptyList<PlaceAccess> each)?  $default,) {final _that = this;
switch (_that) {
case _GroupAccess() when $default != null:
return $default(_that.each);case _:
  return null;

}
}

}

/// @nodoc


class _GroupAccess extends GroupAccess {
  const _GroupAccess(this.each): super._();
  

@override final  NonEmptyList<PlaceAccess> each;

/// Create a copy of GroupAccess
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GroupAccessCopyWith<_GroupAccess> get copyWith => __$GroupAccessCopyWithImpl<_GroupAccess>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GroupAccess&&(identical(other.each, each) || other.each == each));
}


@override
int get hashCode {
    return Object.hash(runtimeType,each);
}

@override
String toString() {
    return 'GroupAccess(each: $each)';
}


}

/// @nodoc
abstract mixin class _$GroupAccessCopyWith<$Res> implements $GroupAccessCopyWith<$Res> {
  factory _$GroupAccessCopyWith(_GroupAccess value, $Res Function(_GroupAccess) _then) = __$GroupAccessCopyWithImpl;
@override @useResult
$Res call({
 NonEmptyList<PlaceAccess> each
});




}
/// @nodoc
class __$GroupAccessCopyWithImpl<$Res>
    implements _$GroupAccessCopyWith<$Res> {
  __$GroupAccessCopyWithImpl(this._self, this._then);

  final _GroupAccess _self;
  final $Res Function(_GroupAccess) _then;

/// Create a copy of GroupAccess
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? each = null,}) {
  return _then(_GroupAccess(
null == each ? _self.each : each // ignore: cast_nullable_to_non_nullable
as NonEmptyList<PlaceAccess>,
  ));
}


}

/// @nodoc
mixin _$AccessComparison {

 IMap<PlaceCode, GroupAccess> get places;/// Per place how the group gets in, for the globe.
 IMap<PlaceCode, AccessStatus> get together;/// The places of each of the [groupWays].
 IMap<AccessStatus, IList<PlaceCode>> get byWay;/// How many places everyone can enter without an embassy visit.
 int get reachableByAll;



@override
bool operator ==(Object other) {
  final _this = this as AccessComparison;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccessComparison&&(identical(other.places, _this.places) || other.places == _this.places)&&(identical(other.together, _this.together) || other.together == _this.together)&&(identical(other.byWay, _this.byWay) || other.byWay == _this.byWay)&&(identical(other.reachableByAll, _this.reachableByAll) || other.reachableByAll == _this.reachableByAll));
}


@override
int get hashCode {
  final _this = this as AccessComparison;
  return Object.hash(runtimeType,_this.places,_this.together,_this.byWay,_this.reachableByAll);
}

@override
String toString() {
  final _this = this as AccessComparison;
  return 'AccessComparison(places: ${_this.places}, together: ${_this.together}, byWay: ${_this.byWay}, reachableByAll: ${_this.reachableByAll})';
}


}





/// @nodoc


class _AccessComparison extends AccessComparison {
  const _AccessComparison({required this.places, required this.together, required this.byWay, required this.reachableByAll}): super._();
  

@override final  IMap<PlaceCode, GroupAccess> places;
/// Per place how the group gets in, for the globe.
@override final  IMap<PlaceCode, AccessStatus> together;
/// The places of each of the [groupWays].
@override final  IMap<AccessStatus, IList<PlaceCode>> byWay;
/// How many places everyone can enter without an embassy visit.
@override final  int reachableByAll;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccessComparison&&(identical(other.places, places) || other.places == places)&&(identical(other.together, together) || other.together == together)&&(identical(other.byWay, byWay) || other.byWay == byWay)&&(identical(other.reachableByAll, reachableByAll) || other.reachableByAll == reachableByAll));
}


@override
int get hashCode {
    return Object.hash(runtimeType,places,together,byWay,reachableByAll);
}

@override
String toString() {
    return 'AccessComparison._internal(places: $places, together: $together, byWay: $byWay, reachableByAll: $reachableByAll)';
}


}




// dart format on
