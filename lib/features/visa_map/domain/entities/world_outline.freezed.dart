// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'world_outline.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OutlinePolygon {

 List<GeoPoint> get border; List<List<GeoPoint>> get holes;
/// Create a copy of OutlinePolygon
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OutlinePolygonCopyWith<OutlinePolygon> get copyWith => _$OutlinePolygonCopyWithImpl<OutlinePolygon>(this as OutlinePolygon, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OutlinePolygon;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OutlinePolygon&&const DeepCollectionEquality().equals(other.border, _this.border)&&const DeepCollectionEquality().equals(other.holes, _this.holes));
}


@override
int get hashCode {
  final _this = this as OutlinePolygon;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.border),const DeepCollectionEquality().hash(_this.holes));
}

@override
String toString() {
  final _this = this as OutlinePolygon;
  return 'OutlinePolygon(border: ${_this.border}, holes: ${_this.holes})';
}


}

/// @nodoc
abstract mixin class $OutlinePolygonCopyWith<$Res>  {
  factory $OutlinePolygonCopyWith(OutlinePolygon value, $Res Function(OutlinePolygon) _then) = _$OutlinePolygonCopyWithImpl;
@useResult
$Res call({
 List<GeoPoint> border, List<List<GeoPoint>> holes
});




}
/// @nodoc
class _$OutlinePolygonCopyWithImpl<$Res>
    implements $OutlinePolygonCopyWith<$Res> {
  _$OutlinePolygonCopyWithImpl(this._self, this._then);

  final OutlinePolygon _self;
  final $Res Function(OutlinePolygon) _then;

/// Create a copy of OutlinePolygon
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? border = null,Object? holes = null,}) {
  return _then(OutlinePolygon(
border: null == border ? _self.border : border // ignore: cast_nullable_to_non_nullable
as List<GeoPoint>,holes: null == holes ? _self.holes : holes // ignore: cast_nullable_to_non_nullable
as List<List<GeoPoint>>,
  ));
}

}


/// Adds pattern-matching-related methods to [OutlinePolygon].
extension OutlinePolygonPatterns on OutlinePolygon {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OutlinePolygon value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OutlinePolygon() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OutlinePolygon value)  $default,){
final _that = this;
switch (_that) {
case _OutlinePolygon():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OutlinePolygon value)?  $default,){
final _that = this;
switch (_that) {
case _OutlinePolygon() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<GeoPoint> border,  List<List<GeoPoint>> holes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OutlinePolygon() when $default != null:
return $default(_that.border,_that.holes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<GeoPoint> border,  List<List<GeoPoint>> holes)  $default,) {final _that = this;
switch (_that) {
case _OutlinePolygon():
return $default(_that.border,_that.holes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<GeoPoint> border,  List<List<GeoPoint>> holes)?  $default,) {final _that = this;
switch (_that) {
case _OutlinePolygon() when $default != null:
return $default(_that.border,_that.holes);case _:
  return null;

}
}

}

/// @nodoc


class _OutlinePolygon implements OutlinePolygon {
  const _OutlinePolygon({required  List<GeoPoint> border, required  List<List<GeoPoint>> holes}): _border = border,_holes = holes;
  

 final  List<GeoPoint> _border;
@override List<GeoPoint> get border {
  if (_border is EqualUnmodifiableListView) return _border;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_border);
}

 final  List<List<GeoPoint>> _holes;
@override List<List<GeoPoint>> get holes {
  if (_holes is EqualUnmodifiableListView) return _holes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_holes);
}


/// Create a copy of OutlinePolygon
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OutlinePolygonCopyWith<_OutlinePolygon> get copyWith => __$OutlinePolygonCopyWithImpl<_OutlinePolygon>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OutlinePolygon&&const DeepCollectionEquality().equals(other.border, _border)&&const DeepCollectionEquality().equals(other.holes, _holes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_border),const DeepCollectionEquality().hash(_holes));
}

@override
String toString() {
    return 'OutlinePolygon(border: $border, holes: $holes)';
}


}

/// @nodoc
abstract mixin class _$OutlinePolygonCopyWith<$Res> implements $OutlinePolygonCopyWith<$Res> {
  factory _$OutlinePolygonCopyWith(_OutlinePolygon value, $Res Function(_OutlinePolygon) _then) = __$OutlinePolygonCopyWithImpl;
@override @useResult
$Res call({
 List<GeoPoint> border, List<List<GeoPoint>> holes
});




}
/// @nodoc
class __$OutlinePolygonCopyWithImpl<$Res>
    implements _$OutlinePolygonCopyWith<$Res> {
  __$OutlinePolygonCopyWithImpl(this._self, this._then);

  final _OutlinePolygon _self;
  final $Res Function(_OutlinePolygon) _then;

/// Create a copy of OutlinePolygon
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? border = null,Object? holes = null,}) {
  return _then(_OutlinePolygon(
border: null == border ? _self._border : border // ignore: cast_nullable_to_non_nullable
as List<GeoPoint>,holes: null == holes ? _self._holes : holes // ignore: cast_nullable_to_non_nullable
as List<List<GeoPoint>>,
  ));
}


}

/// @nodoc
mixin _$OutlineShape {

 Option<PlaceCode> get place; List<OutlinePolygon> get polygons;
/// Create a copy of OutlineShape
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OutlineShapeCopyWith<OutlineShape> get copyWith => _$OutlineShapeCopyWithImpl<OutlineShape>(this as OutlineShape, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OutlineShape;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OutlineShape&&(identical(other.place, _this.place) || other.place == _this.place)&&const DeepCollectionEquality().equals(other.polygons, _this.polygons));
}


@override
int get hashCode {
  final _this = this as OutlineShape;
  return Object.hash(runtimeType,_this.place,const DeepCollectionEquality().hash(_this.polygons));
}

@override
String toString() {
  final _this = this as OutlineShape;
  return 'OutlineShape(place: ${_this.place}, polygons: ${_this.polygons})';
}


}

/// @nodoc
abstract mixin class $OutlineShapeCopyWith<$Res>  {
  factory $OutlineShapeCopyWith(OutlineShape value, $Res Function(OutlineShape) _then) = _$OutlineShapeCopyWithImpl;
@useResult
$Res call({
 Option<PlaceCode> place, List<OutlinePolygon> polygons
});




}
/// @nodoc
class _$OutlineShapeCopyWithImpl<$Res>
    implements $OutlineShapeCopyWith<$Res> {
  _$OutlineShapeCopyWithImpl(this._self, this._then);

  final OutlineShape _self;
  final $Res Function(OutlineShape) _then;

/// Create a copy of OutlineShape
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? place = null,Object? polygons = null,}) {
  return _then(OutlineShape(
place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as Option<PlaceCode>,polygons: null == polygons ? _self.polygons : polygons // ignore: cast_nullable_to_non_nullable
as List<OutlinePolygon>,
  ));
}

}


/// Adds pattern-matching-related methods to [OutlineShape].
extension OutlineShapePatterns on OutlineShape {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OutlineShape value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OutlineShape() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OutlineShape value)  $default,){
final _that = this;
switch (_that) {
case _OutlineShape():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OutlineShape value)?  $default,){
final _that = this;
switch (_that) {
case _OutlineShape() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Option<PlaceCode> place,  List<OutlinePolygon> polygons)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OutlineShape() when $default != null:
return $default(_that.place,_that.polygons);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Option<PlaceCode> place,  List<OutlinePolygon> polygons)  $default,) {final _that = this;
switch (_that) {
case _OutlineShape():
return $default(_that.place,_that.polygons);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Option<PlaceCode> place,  List<OutlinePolygon> polygons)?  $default,) {final _that = this;
switch (_that) {
case _OutlineShape() when $default != null:
return $default(_that.place,_that.polygons);case _:
  return null;

}
}

}

/// @nodoc


class _OutlineShape implements OutlineShape {
  const _OutlineShape({required this.place, required  List<OutlinePolygon> polygons}): _polygons = polygons;
  

@override final  Option<PlaceCode> place;
 final  List<OutlinePolygon> _polygons;
@override List<OutlinePolygon> get polygons {
  if (_polygons is EqualUnmodifiableListView) return _polygons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_polygons);
}


/// Create a copy of OutlineShape
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OutlineShapeCopyWith<_OutlineShape> get copyWith => __$OutlineShapeCopyWithImpl<_OutlineShape>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OutlineShape&&(identical(other.place, place) || other.place == place)&&const DeepCollectionEquality().equals(other.polygons, _polygons));
}


@override
int get hashCode {
    return Object.hash(runtimeType,place,const DeepCollectionEquality().hash(_polygons));
}

@override
String toString() {
    return 'OutlineShape(place: $place, polygons: $polygons)';
}


}

/// @nodoc
abstract mixin class _$OutlineShapeCopyWith<$Res> implements $OutlineShapeCopyWith<$Res> {
  factory _$OutlineShapeCopyWith(_OutlineShape value, $Res Function(_OutlineShape) _then) = __$OutlineShapeCopyWithImpl;
@override @useResult
$Res call({
 Option<PlaceCode> place, List<OutlinePolygon> polygons
});




}
/// @nodoc
class __$OutlineShapeCopyWithImpl<$Res>
    implements _$OutlineShapeCopyWith<$Res> {
  __$OutlineShapeCopyWithImpl(this._self, this._then);

  final _OutlineShape _self;
  final $Res Function(_OutlineShape) _then;

/// Create a copy of OutlineShape
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? place = null,Object? polygons = null,}) {
  return _then(_OutlineShape(
place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as Option<PlaceCode>,polygons: null == polygons ? _self._polygons : polygons // ignore: cast_nullable_to_non_nullable
as List<OutlinePolygon>,
  ));
}


}

/// @nodoc
mixin _$PlacePosition {

/// Where a dot or a label goes.
 GeoPoint get center;/// Corners of its main landmass.
 GeoPoint get southWest;/// Corners of its main landmass.
 GeoPoint get northEast;/// Whether it is too small to tap, so it also gets a dot.
 bool get isDot;
/// Create a copy of PlacePosition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlacePositionCopyWith<PlacePosition> get copyWith => _$PlacePositionCopyWithImpl<PlacePosition>(this as PlacePosition, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PlacePosition;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlacePosition&&(identical(other.center, _this.center) || other.center == _this.center)&&(identical(other.southWest, _this.southWest) || other.southWest == _this.southWest)&&(identical(other.northEast, _this.northEast) || other.northEast == _this.northEast)&&(identical(other.isDot, _this.isDot) || other.isDot == _this.isDot));
}


@override
int get hashCode {
  final _this = this as PlacePosition;
  return Object.hash(runtimeType,_this.center,_this.southWest,_this.northEast,_this.isDot);
}

@override
String toString() {
  final _this = this as PlacePosition;
  return 'PlacePosition(center: ${_this.center}, southWest: ${_this.southWest}, northEast: ${_this.northEast}, isDot: ${_this.isDot})';
}


}

/// @nodoc
abstract mixin class $PlacePositionCopyWith<$Res>  {
  factory $PlacePositionCopyWith(PlacePosition value, $Res Function(PlacePosition) _then) = _$PlacePositionCopyWithImpl;
@useResult
$Res call({
 GeoPoint center, GeoPoint southWest, GeoPoint northEast, bool isDot
});




}
/// @nodoc
class _$PlacePositionCopyWithImpl<$Res>
    implements $PlacePositionCopyWith<$Res> {
  _$PlacePositionCopyWithImpl(this._self, this._then);

  final PlacePosition _self;
  final $Res Function(PlacePosition) _then;

/// Create a copy of PlacePosition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? center = null,Object? southWest = null,Object? northEast = null,Object? isDot = null,}) {
  return _then(PlacePosition(
center: null == center ? _self.center : center // ignore: cast_nullable_to_non_nullable
as GeoPoint,southWest: null == southWest ? _self.southWest : southWest // ignore: cast_nullable_to_non_nullable
as GeoPoint,northEast: null == northEast ? _self.northEast : northEast // ignore: cast_nullable_to_non_nullable
as GeoPoint,isDot: null == isDot ? _self.isDot : isDot // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PlacePosition].
extension PlacePositionPatterns on PlacePosition {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlacePosition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlacePosition() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlacePosition value)  $default,){
final _that = this;
switch (_that) {
case _PlacePosition():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlacePosition value)?  $default,){
final _that = this;
switch (_that) {
case _PlacePosition() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( GeoPoint center,  GeoPoint southWest,  GeoPoint northEast,  bool isDot)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlacePosition() when $default != null:
return $default(_that.center,_that.southWest,_that.northEast,_that.isDot);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( GeoPoint center,  GeoPoint southWest,  GeoPoint northEast,  bool isDot)  $default,) {final _that = this;
switch (_that) {
case _PlacePosition():
return $default(_that.center,_that.southWest,_that.northEast,_that.isDot);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( GeoPoint center,  GeoPoint southWest,  GeoPoint northEast,  bool isDot)?  $default,) {final _that = this;
switch (_that) {
case _PlacePosition() when $default != null:
return $default(_that.center,_that.southWest,_that.northEast,_that.isDot);case _:
  return null;

}
}

}

/// @nodoc


class _PlacePosition implements PlacePosition {
  const _PlacePosition({required this.center, required this.southWest, required this.northEast, required this.isDot});
  

/// Where a dot or a label goes.
@override final  GeoPoint center;
/// Corners of its main landmass.
@override final  GeoPoint southWest;
/// Corners of its main landmass.
@override final  GeoPoint northEast;
/// Whether it is too small to tap, so it also gets a dot.
@override final  bool isDot;

/// Create a copy of PlacePosition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlacePositionCopyWith<_PlacePosition> get copyWith => __$PlacePositionCopyWithImpl<_PlacePosition>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlacePosition&&(identical(other.center, center) || other.center == center)&&(identical(other.southWest, southWest) || other.southWest == southWest)&&(identical(other.northEast, northEast) || other.northEast == northEast)&&(identical(other.isDot, isDot) || other.isDot == isDot));
}


@override
int get hashCode {
    return Object.hash(runtimeType,center,southWest,northEast,isDot);
}

@override
String toString() {
    return 'PlacePosition(center: $center, southWest: $southWest, northEast: $northEast, isDot: $isDot)';
}


}

/// @nodoc
abstract mixin class _$PlacePositionCopyWith<$Res> implements $PlacePositionCopyWith<$Res> {
  factory _$PlacePositionCopyWith(_PlacePosition value, $Res Function(_PlacePosition) _then) = __$PlacePositionCopyWithImpl;
@override @useResult
$Res call({
 GeoPoint center, GeoPoint southWest, GeoPoint northEast, bool isDot
});




}
/// @nodoc
class __$PlacePositionCopyWithImpl<$Res>
    implements _$PlacePositionCopyWith<$Res> {
  __$PlacePositionCopyWithImpl(this._self, this._then);

  final _PlacePosition _self;
  final $Res Function(_PlacePosition) _then;

/// Create a copy of PlacePosition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? center = null,Object? southWest = null,Object? northEast = null,Object? isDot = null,}) {
  return _then(_PlacePosition(
center: null == center ? _self.center : center // ignore: cast_nullable_to_non_nullable
as GeoPoint,southWest: null == southWest ? _self.southWest : southWest // ignore: cast_nullable_to_non_nullable
as GeoPoint,northEast: null == northEast ? _self.northEast : northEast // ignore: cast_nullable_to_non_nullable
as GeoPoint,isDot: null == isDot ? _self.isDot : isDot // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$WorldOutline {

 List<OutlineShape> get shapes; Map<PlaceCode, PlacePosition> get positions;
/// Create a copy of WorldOutline
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorldOutlineCopyWith<WorldOutline> get copyWith => _$WorldOutlineCopyWithImpl<WorldOutline>(this as WorldOutline, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WorldOutline;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorldOutline&&const DeepCollectionEquality().equals(other.shapes, _this.shapes)&&const DeepCollectionEquality().equals(other.positions, _this.positions));
}


@override
int get hashCode {
  final _this = this as WorldOutline;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.shapes),const DeepCollectionEquality().hash(_this.positions));
}

@override
String toString() {
  final _this = this as WorldOutline;
  return 'WorldOutline(shapes: ${_this.shapes}, positions: ${_this.positions})';
}


}

/// @nodoc
abstract mixin class $WorldOutlineCopyWith<$Res>  {
  factory $WorldOutlineCopyWith(WorldOutline value, $Res Function(WorldOutline) _then) = _$WorldOutlineCopyWithImpl;
@useResult
$Res call({
 List<OutlineShape> shapes, Map<PlaceCode, PlacePosition> positions
});




}
/// @nodoc
class _$WorldOutlineCopyWithImpl<$Res>
    implements $WorldOutlineCopyWith<$Res> {
  _$WorldOutlineCopyWithImpl(this._self, this._then);

  final WorldOutline _self;
  final $Res Function(WorldOutline) _then;

/// Create a copy of WorldOutline
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? shapes = null,Object? positions = null,}) {
  return _then(WorldOutline(
shapes: null == shapes ? _self.shapes : shapes // ignore: cast_nullable_to_non_nullable
as List<OutlineShape>,positions: null == positions ? _self.positions : positions // ignore: cast_nullable_to_non_nullable
as Map<PlaceCode, PlacePosition>,
  ));
}

}


/// Adds pattern-matching-related methods to [WorldOutline].
extension WorldOutlinePatterns on WorldOutline {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorldOutline value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorldOutline() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorldOutline value)  $default,){
final _that = this;
switch (_that) {
case _WorldOutline():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorldOutline value)?  $default,){
final _that = this;
switch (_that) {
case _WorldOutline() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<OutlineShape> shapes,  Map<PlaceCode, PlacePosition> positions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorldOutline() when $default != null:
return $default(_that.shapes,_that.positions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<OutlineShape> shapes,  Map<PlaceCode, PlacePosition> positions)  $default,) {final _that = this;
switch (_that) {
case _WorldOutline():
return $default(_that.shapes,_that.positions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<OutlineShape> shapes,  Map<PlaceCode, PlacePosition> positions)?  $default,) {final _that = this;
switch (_that) {
case _WorldOutline() when $default != null:
return $default(_that.shapes,_that.positions);case _:
  return null;

}
}

}

/// @nodoc


class _WorldOutline implements WorldOutline {
  const _WorldOutline({required  List<OutlineShape> shapes, required  Map<PlaceCode, PlacePosition> positions}): _shapes = shapes,_positions = positions;
  

 final  List<OutlineShape> _shapes;
@override List<OutlineShape> get shapes {
  if (_shapes is EqualUnmodifiableListView) return _shapes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_shapes);
}

 final  Map<PlaceCode, PlacePosition> _positions;
@override Map<PlaceCode, PlacePosition> get positions {
  if (_positions is EqualUnmodifiableMapView) return _positions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_positions);
}


/// Create a copy of WorldOutline
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorldOutlineCopyWith<_WorldOutline> get copyWith => __$WorldOutlineCopyWithImpl<_WorldOutline>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorldOutline&&const DeepCollectionEquality().equals(other.shapes, _shapes)&&const DeepCollectionEquality().equals(other.positions, _positions));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_shapes),const DeepCollectionEquality().hash(_positions));
}

@override
String toString() {
    return 'WorldOutline(shapes: $shapes, positions: $positions)';
}


}

/// @nodoc
abstract mixin class _$WorldOutlineCopyWith<$Res> implements $WorldOutlineCopyWith<$Res> {
  factory _$WorldOutlineCopyWith(_WorldOutline value, $Res Function(_WorldOutline) _then) = __$WorldOutlineCopyWithImpl;
@override @useResult
$Res call({
 List<OutlineShape> shapes, Map<PlaceCode, PlacePosition> positions
});




}
/// @nodoc
class __$WorldOutlineCopyWithImpl<$Res>
    implements _$WorldOutlineCopyWith<$Res> {
  __$WorldOutlineCopyWithImpl(this._self, this._then);

  final _WorldOutline _self;
  final $Res Function(_WorldOutline) _then;

/// Create a copy of WorldOutline
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? shapes = null,Object? positions = null,}) {
  return _then(_WorldOutline(
shapes: null == shapes ? _self._shapes : shapes // ignore: cast_nullable_to_non_nullable
as List<OutlineShape>,positions: null == positions ? _self._positions : positions // ignore: cast_nullable_to_non_nullable
as Map<PlaceCode, PlacePosition>,
  ));
}


}

// dart format on
