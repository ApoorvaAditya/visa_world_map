// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'favorites.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Favorites {

 ISet<PlaceCode> get places;
/// Create a copy of Favorites
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FavoritesCopyWith<Favorites> get copyWith => _$FavoritesCopyWithImpl<Favorites>(this as Favorites, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Favorites;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Favorites&&const DeepCollectionEquality().equals(other.places, _this.places));
}


@override
int get hashCode {
  final _this = this as Favorites;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.places));
}

@override
String toString() {
  final _this = this as Favorites;
  return 'Favorites(places: ${_this.places})';
}


}

/// @nodoc
abstract mixin class $FavoritesCopyWith<$Res>  {
  factory $FavoritesCopyWith(Favorites value, $Res Function(Favorites) _then) = _$FavoritesCopyWithImpl;
@useResult
$Res call({
 ISet<PlaceCode> places
});




}
/// @nodoc
class _$FavoritesCopyWithImpl<$Res>
    implements $FavoritesCopyWith<$Res> {
  _$FavoritesCopyWithImpl(this._self, this._then);

  final Favorites _self;
  final $Res Function(Favorites) _then;

/// Create a copy of Favorites
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? places = null,}) {
  return _then(Favorites(
null == places ? _self.places : places // ignore: cast_nullable_to_non_nullable
as ISet<PlaceCode>,
  ));
}

}


/// Adds pattern-matching-related methods to [Favorites].
extension FavoritesPatterns on Favorites {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Favorites value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Favorites() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Favorites value)  $default,){
final _that = this;
switch (_that) {
case _Favorites():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Favorites value)?  $default,){
final _that = this;
switch (_that) {
case _Favorites() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ISet<PlaceCode> places)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Favorites() when $default != null:
return $default(_that.places);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ISet<PlaceCode> places)  $default,) {final _that = this;
switch (_that) {
case _Favorites():
return $default(_that.places);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ISet<PlaceCode> places)?  $default,) {final _that = this;
switch (_that) {
case _Favorites() when $default != null:
return $default(_that.places);case _:
  return null;

}
}

}

/// @nodoc


class _Favorites extends Favorites {
  const _Favorites(this.places): super._();
  

@override final  ISet<PlaceCode> places;

/// Create a copy of Favorites
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FavoritesCopyWith<_Favorites> get copyWith => __$FavoritesCopyWithImpl<_Favorites>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Favorites&&const DeepCollectionEquality().equals(other.places, places));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(places));
}

@override
String toString() {
    return 'Favorites(places: $places)';
}


}

/// @nodoc
abstract mixin class _$FavoritesCopyWith<$Res> implements $FavoritesCopyWith<$Res> {
  factory _$FavoritesCopyWith(_Favorites value, $Res Function(_Favorites) _then) = __$FavoritesCopyWithImpl;
@override @useResult
$Res call({
 ISet<PlaceCode> places
});




}
/// @nodoc
class __$FavoritesCopyWithImpl<$Res>
    implements _$FavoritesCopyWith<$Res> {
  __$FavoritesCopyWithImpl(this._self, this._then);

  final _Favorites _self;
  final $Res Function(_Favorites) _then;

/// Create a copy of Favorites
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? places = null,}) {
  return _then(_Favorites(
null == places ? _self.places : places // ignore: cast_nullable_to_non_nullable
as ISet<PlaceCode>,
  ));
}


}

// dart format on
