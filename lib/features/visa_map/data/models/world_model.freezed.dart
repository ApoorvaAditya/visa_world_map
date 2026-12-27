// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'world_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WorldModel {

 List<ShapeModel> get shapes; Map<String, PositionModel> get places;
/// Create a copy of WorldModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorldModelCopyWith<WorldModel> get copyWith => _$WorldModelCopyWithImpl<WorldModel>(this as WorldModel, _$identity);

  /// Serializes this WorldModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WorldModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorldModel&&const DeepCollectionEquality().equals(other.shapes, _this.shapes)&&const DeepCollectionEquality().equals(other.places, _this.places));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WorldModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.shapes),const DeepCollectionEquality().hash(_this.places));
}

@override
String toString() {
  final _this = this as WorldModel;
  return 'WorldModel(shapes: ${_this.shapes}, places: ${_this.places})';
}


}

/// @nodoc
abstract mixin class $WorldModelCopyWith<$Res>  {
  factory $WorldModelCopyWith(WorldModel value, $Res Function(WorldModel) _then) = _$WorldModelCopyWithImpl;
@useResult
$Res call({
 List<ShapeModel> shapes, Map<String, PositionModel> places
});




}
/// @nodoc
class _$WorldModelCopyWithImpl<$Res>
    implements $WorldModelCopyWith<$Res> {
  _$WorldModelCopyWithImpl(this._self, this._then);

  final WorldModel _self;
  final $Res Function(WorldModel) _then;

/// Create a copy of WorldModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? shapes = null,Object? places = null,}) {
  return _then(WorldModel(
shapes: null == shapes ? _self.shapes : shapes // ignore: cast_nullable_to_non_nullable
as List<ShapeModel>,places: null == places ? _self.places : places // ignore: cast_nullable_to_non_nullable
as Map<String, PositionModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [WorldModel].
extension WorldModelPatterns on WorldModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorldModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorldModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorldModel value)  $default,){
final _that = this;
switch (_that) {
case _WorldModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorldModel value)?  $default,){
final _that = this;
switch (_that) {
case _WorldModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ShapeModel> shapes,  Map<String, PositionModel> places)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorldModel() when $default != null:
return $default(_that.shapes,_that.places);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ShapeModel> shapes,  Map<String, PositionModel> places)  $default,) {final _that = this;
switch (_that) {
case _WorldModel():
return $default(_that.shapes,_that.places);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ShapeModel> shapes,  Map<String, PositionModel> places)?  $default,) {final _that = this;
switch (_that) {
case _WorldModel() when $default != null:
return $default(_that.shapes,_that.places);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorldModel extends WorldModel {
  const _WorldModel({required  List<ShapeModel> shapes, required  Map<String, PositionModel> places}): _shapes = shapes,_places = places,super._();
  factory _WorldModel.fromJson(Map<String, dynamic> json) => _$WorldModelFromJson(json);

 final  List<ShapeModel> _shapes;
@override List<ShapeModel> get shapes {
  if (_shapes is EqualUnmodifiableListView) return _shapes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_shapes);
}

 final  Map<String, PositionModel> _places;
@override Map<String, PositionModel> get places {
  if (_places is EqualUnmodifiableMapView) return _places;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_places);
}


/// Create a copy of WorldModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorldModelCopyWith<_WorldModel> get copyWith => __$WorldModelCopyWithImpl<_WorldModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorldModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorldModel&&const DeepCollectionEquality().equals(other.shapes, _shapes)&&const DeepCollectionEquality().equals(other.places, _places));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_shapes),const DeepCollectionEquality().hash(_places));
}

@override
String toString() {
    return 'WorldModel(shapes: $shapes, places: $places)';
}


}

/// @nodoc
abstract mixin class _$WorldModelCopyWith<$Res> implements $WorldModelCopyWith<$Res> {
  factory _$WorldModelCopyWith(_WorldModel value, $Res Function(_WorldModel) _then) = __$WorldModelCopyWithImpl;
@override @useResult
$Res call({
 List<ShapeModel> shapes, Map<String, PositionModel> places
});




}
/// @nodoc
class __$WorldModelCopyWithImpl<$Res>
    implements _$WorldModelCopyWith<$Res> {
  __$WorldModelCopyWithImpl(this._self, this._then);

  final _WorldModel _self;
  final $Res Function(_WorldModel) _then;

/// Create a copy of WorldModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? shapes = null,Object? places = null,}) {
  return _then(_WorldModel(
shapes: null == shapes ? _self._shapes : shapes // ignore: cast_nullable_to_non_nullable
as List<ShapeModel>,places: null == places ? _self._places : places // ignore: cast_nullable_to_non_nullable
as Map<String, PositionModel>,
  ));
}


}


/// @nodoc
mixin _$ShapeModel {

 List<List<List<int>>> get polygons; String? get code;
/// Create a copy of ShapeModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShapeModelCopyWith<ShapeModel> get copyWith => _$ShapeModelCopyWithImpl<ShapeModel>(this as ShapeModel, _$identity);

  /// Serializes this ShapeModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShapeModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShapeModel&&const DeepCollectionEquality().equals(other.polygons, _this.polygons)&&(identical(other.code, _this.code) || other.code == _this.code));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShapeModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.polygons),_this.code);
}

@override
String toString() {
  final _this = this as ShapeModel;
  return 'ShapeModel(polygons: ${_this.polygons}, code: ${_this.code})';
}


}

/// @nodoc
abstract mixin class $ShapeModelCopyWith<$Res>  {
  factory $ShapeModelCopyWith(ShapeModel value, $Res Function(ShapeModel) _then) = _$ShapeModelCopyWithImpl;
@useResult
$Res call({
 List<List<List<int>>> polygons, String? code
});




}
/// @nodoc
class _$ShapeModelCopyWithImpl<$Res>
    implements $ShapeModelCopyWith<$Res> {
  _$ShapeModelCopyWithImpl(this._self, this._then);

  final ShapeModel _self;
  final $Res Function(ShapeModel) _then;

/// Create a copy of ShapeModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? polygons = null,Object? code = freezed,}) {
  return _then(ShapeModel(
polygons: null == polygons ? _self.polygons : polygons // ignore: cast_nullable_to_non_nullable
as List<List<List<int>>>,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ShapeModel].
extension ShapeModelPatterns on ShapeModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShapeModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShapeModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShapeModel value)  $default,){
final _that = this;
switch (_that) {
case _ShapeModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShapeModel value)?  $default,){
final _that = this;
switch (_that) {
case _ShapeModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<List<List<int>>> polygons,  String? code)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShapeModel() when $default != null:
return $default(_that.polygons,_that.code);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<List<List<int>>> polygons,  String? code)  $default,) {final _that = this;
switch (_that) {
case _ShapeModel():
return $default(_that.polygons,_that.code);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<List<List<int>>> polygons,  String? code)?  $default,) {final _that = this;
switch (_that) {
case _ShapeModel() when $default != null:
return $default(_that.polygons,_that.code);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShapeModel extends ShapeModel {
  const _ShapeModel({required  List<List<List<int>>> polygons, this.code}): _polygons = polygons,super._();
  factory _ShapeModel.fromJson(Map<String, dynamic> json) => _$ShapeModelFromJson(json);

 final  List<List<List<int>>> _polygons;
@override List<List<List<int>>> get polygons {
  if (_polygons is EqualUnmodifiableListView) return _polygons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_polygons);
}

@override final  String? code;

/// Create a copy of ShapeModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShapeModelCopyWith<_ShapeModel> get copyWith => __$ShapeModelCopyWithImpl<_ShapeModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShapeModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShapeModel&&const DeepCollectionEquality().equals(other.polygons, _polygons)&&(identical(other.code, code) || other.code == code));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_polygons),code);
}

@override
String toString() {
    return 'ShapeModel(polygons: $polygons, code: $code)';
}


}

/// @nodoc
abstract mixin class _$ShapeModelCopyWith<$Res> implements $ShapeModelCopyWith<$Res> {
  factory _$ShapeModelCopyWith(_ShapeModel value, $Res Function(_ShapeModel) _then) = __$ShapeModelCopyWithImpl;
@override @useResult
$Res call({
 List<List<List<int>>> polygons, String? code
});




}
/// @nodoc
class __$ShapeModelCopyWithImpl<$Res>
    implements _$ShapeModelCopyWith<$Res> {
  __$ShapeModelCopyWithImpl(this._self, this._then);

  final _ShapeModel _self;
  final $Res Function(_ShapeModel) _then;

/// Create a copy of ShapeModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? polygons = null,Object? code = freezed,}) {
  return _then(_ShapeModel(
polygons: null == polygons ? _self._polygons : polygons // ignore: cast_nullable_to_non_nullable
as List<List<List<int>>>,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PositionModel {

 List<double> get center; List<double> get bounds; bool get dot;
/// Create a copy of PositionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PositionModelCopyWith<PositionModel> get copyWith => _$PositionModelCopyWithImpl<PositionModel>(this as PositionModel, _$identity);

  /// Serializes this PositionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PositionModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PositionModel&&const DeepCollectionEquality().equals(other.center, _this.center)&&const DeepCollectionEquality().equals(other.bounds, _this.bounds)&&(identical(other.dot, _this.dot) || other.dot == _this.dot));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PositionModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.center),const DeepCollectionEquality().hash(_this.bounds),_this.dot);
}

@override
String toString() {
  final _this = this as PositionModel;
  return 'PositionModel(center: ${_this.center}, bounds: ${_this.bounds}, dot: ${_this.dot})';
}


}

/// @nodoc
abstract mixin class $PositionModelCopyWith<$Res>  {
  factory $PositionModelCopyWith(PositionModel value, $Res Function(PositionModel) _then) = _$PositionModelCopyWithImpl;
@useResult
$Res call({
 List<double> center, List<double> bounds, bool dot
});




}
/// @nodoc
class _$PositionModelCopyWithImpl<$Res>
    implements $PositionModelCopyWith<$Res> {
  _$PositionModelCopyWithImpl(this._self, this._then);

  final PositionModel _self;
  final $Res Function(PositionModel) _then;

/// Create a copy of PositionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? center = null,Object? bounds = null,Object? dot = null,}) {
  return _then(PositionModel(
center: null == center ? _self.center : center // ignore: cast_nullable_to_non_nullable
as List<double>,bounds: null == bounds ? _self.bounds : bounds // ignore: cast_nullable_to_non_nullable
as List<double>,dot: null == dot ? _self.dot : dot // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PositionModel].
extension PositionModelPatterns on PositionModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PositionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PositionModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PositionModel value)  $default,){
final _that = this;
switch (_that) {
case _PositionModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PositionModel value)?  $default,){
final _that = this;
switch (_that) {
case _PositionModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<double> center,  List<double> bounds,  bool dot)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PositionModel() when $default != null:
return $default(_that.center,_that.bounds,_that.dot);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<double> center,  List<double> bounds,  bool dot)  $default,) {final _that = this;
switch (_that) {
case _PositionModel():
return $default(_that.center,_that.bounds,_that.dot);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<double> center,  List<double> bounds,  bool dot)?  $default,) {final _that = this;
switch (_that) {
case _PositionModel() when $default != null:
return $default(_that.center,_that.bounds,_that.dot);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PositionModel extends PositionModel {
  const _PositionModel({required  List<double> center, required  List<double> bounds, required this.dot}): _center = center,_bounds = bounds,super._();
  factory _PositionModel.fromJson(Map<String, dynamic> json) => _$PositionModelFromJson(json);

 final  List<double> _center;
@override List<double> get center {
  if (_center is EqualUnmodifiableListView) return _center;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_center);
}

 final  List<double> _bounds;
@override List<double> get bounds {
  if (_bounds is EqualUnmodifiableListView) return _bounds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bounds);
}

@override final  bool dot;

/// Create a copy of PositionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PositionModelCopyWith<_PositionModel> get copyWith => __$PositionModelCopyWithImpl<_PositionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PositionModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PositionModel&&const DeepCollectionEquality().equals(other.center, _center)&&const DeepCollectionEquality().equals(other.bounds, _bounds)&&(identical(other.dot, dot) || other.dot == dot));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_center),const DeepCollectionEquality().hash(_bounds),dot);
}

@override
String toString() {
    return 'PositionModel(center: $center, bounds: $bounds, dot: $dot)';
}


}

/// @nodoc
abstract mixin class _$PositionModelCopyWith<$Res> implements $PositionModelCopyWith<$Res> {
  factory _$PositionModelCopyWith(_PositionModel value, $Res Function(_PositionModel) _then) = __$PositionModelCopyWithImpl;
@override @useResult
$Res call({
 List<double> center, List<double> bounds, bool dot
});




}
/// @nodoc
class __$PositionModelCopyWithImpl<$Res>
    implements _$PositionModelCopyWith<$Res> {
  __$PositionModelCopyWithImpl(this._self, this._then);

  final _PositionModel _self;
  final $Res Function(_PositionModel) _then;

/// Create a copy of PositionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? center = null,Object? bounds = null,Object? dot = null,}) {
  return _then(_PositionModel(
center: null == center ? _self._center : center // ignore: cast_nullable_to_non_nullable
as List<double>,bounds: null == bounds ? _self._bounds : bounds // ignore: cast_nullable_to_non_nullable
as List<double>,dot: null == dot ? _self.dot : dot // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
