// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'favorites_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FavoritesModel {

 List<String> get places;
/// Create a copy of FavoritesModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FavoritesModelCopyWith<FavoritesModel> get copyWith => _$FavoritesModelCopyWithImpl<FavoritesModel>(this as FavoritesModel, _$identity);

  /// Serializes this FavoritesModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FavoritesModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FavoritesModel&&const DeepCollectionEquality().equals(other.places, _this.places));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FavoritesModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.places));
}

@override
String toString() {
  final _this = this as FavoritesModel;
  return 'FavoritesModel(places: ${_this.places})';
}


}

/// @nodoc
abstract mixin class $FavoritesModelCopyWith<$Res>  {
  factory $FavoritesModelCopyWith(FavoritesModel value, $Res Function(FavoritesModel) _then) = _$FavoritesModelCopyWithImpl;
@useResult
$Res call({
 List<String> places
});




}
/// @nodoc
class _$FavoritesModelCopyWithImpl<$Res>
    implements $FavoritesModelCopyWith<$Res> {
  _$FavoritesModelCopyWithImpl(this._self, this._then);

  final FavoritesModel _self;
  final $Res Function(FavoritesModel) _then;

/// Create a copy of FavoritesModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? places = null,}) {
  return _then(FavoritesModel(
places: null == places ? _self.places : places // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [FavoritesModel].
extension FavoritesModelPatterns on FavoritesModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FavoritesModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FavoritesModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FavoritesModel value)  $default,){
final _that = this;
switch (_that) {
case _FavoritesModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FavoritesModel value)?  $default,){
final _that = this;
switch (_that) {
case _FavoritesModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> places)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FavoritesModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> places)  $default,) {final _that = this;
switch (_that) {
case _FavoritesModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> places)?  $default,) {final _that = this;
switch (_that) {
case _FavoritesModel() when $default != null:
return $default(_that.places);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FavoritesModel extends FavoritesModel {
  const _FavoritesModel({required  List<String> places}): _places = places,super._();
  factory _FavoritesModel.fromJson(Map<String, dynamic> json) => _$FavoritesModelFromJson(json);

 final  List<String> _places;
@override List<String> get places {
  if (_places is EqualUnmodifiableListView) return _places;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_places);
}


/// Create a copy of FavoritesModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FavoritesModelCopyWith<_FavoritesModel> get copyWith => __$FavoritesModelCopyWithImpl<_FavoritesModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FavoritesModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FavoritesModel&&const DeepCollectionEquality().equals(other.places, _places));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_places));
}

@override
String toString() {
    return 'FavoritesModel(places: $places)';
}


}

/// @nodoc
abstract mixin class _$FavoritesModelCopyWith<$Res> implements $FavoritesModelCopyWith<$Res> {
  factory _$FavoritesModelCopyWith(_FavoritesModel value, $Res Function(_FavoritesModel) _then) = __$FavoritesModelCopyWithImpl;
@override @useResult
$Res call({
 List<String> places
});




}
/// @nodoc
class __$FavoritesModelCopyWithImpl<$Res>
    implements _$FavoritesModelCopyWith<$Res> {
  __$FavoritesModelCopyWithImpl(this._self, this._then);

  final _FavoritesModel _self;
  final $Res Function(_FavoritesModel) _then;

/// Create a copy of FavoritesModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? places = null,}) {
  return _then(_FavoritesModel(
places: null == places ? _self._places : places // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
