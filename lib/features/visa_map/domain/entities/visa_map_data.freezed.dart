// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'visa_map_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VisaMapData {

 VisaCatalog get catalog; WorldOutline get outline;
/// Create a copy of VisaMapData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisaMapDataCopyWith<VisaMapData> get copyWith => _$VisaMapDataCopyWithImpl<VisaMapData>(this as VisaMapData, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as VisaMapData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VisaMapData&&(identical(other.catalog, _this.catalog) || other.catalog == _this.catalog)&&(identical(other.outline, _this.outline) || other.outline == _this.outline));
}


@override
int get hashCode {
  final _this = this as VisaMapData;
  return Object.hash(runtimeType,_this.catalog,_this.outline);
}

@override
String toString() {
  final _this = this as VisaMapData;
  return 'VisaMapData(catalog: ${_this.catalog}, outline: ${_this.outline})';
}


}

/// @nodoc
abstract mixin class $VisaMapDataCopyWith<$Res>  {
  factory $VisaMapDataCopyWith(VisaMapData value, $Res Function(VisaMapData) _then) = _$VisaMapDataCopyWithImpl;
@useResult
$Res call({
 VisaCatalog catalog, WorldOutline outline
});


$VisaCatalogCopyWith<$Res> get catalog;$WorldOutlineCopyWith<$Res> get outline;

}
/// @nodoc
class _$VisaMapDataCopyWithImpl<$Res>
    implements $VisaMapDataCopyWith<$Res> {
  _$VisaMapDataCopyWithImpl(this._self, this._then);

  final VisaMapData _self;
  final $Res Function(VisaMapData) _then;

/// Create a copy of VisaMapData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? catalog = null,Object? outline = null,}) {
  return _then(VisaMapData(
catalog: null == catalog ? _self.catalog : catalog // ignore: cast_nullable_to_non_nullable
as VisaCatalog,outline: null == outline ? _self.outline : outline // ignore: cast_nullable_to_non_nullable
as WorldOutline,
  ));
}
/// Create a copy of VisaMapData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VisaCatalogCopyWith<$Res> get catalog {
  
  return $VisaCatalogCopyWith<$Res>(_self.catalog, (value) {
    return _then(_self.copyWith(catalog: value));
  });
}/// Create a copy of VisaMapData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorldOutlineCopyWith<$Res> get outline {
  
  return $WorldOutlineCopyWith<$Res>(_self.outline, (value) {
    return _then(_self.copyWith(outline: value));
  });
}
}


/// Adds pattern-matching-related methods to [VisaMapData].
extension VisaMapDataPatterns on VisaMapData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VisaMapData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VisaMapData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VisaMapData value)  $default,){
final _that = this;
switch (_that) {
case _VisaMapData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VisaMapData value)?  $default,){
final _that = this;
switch (_that) {
case _VisaMapData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( VisaCatalog catalog,  WorldOutline outline)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VisaMapData() when $default != null:
return $default(_that.catalog,_that.outline);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( VisaCatalog catalog,  WorldOutline outline)  $default,) {final _that = this;
switch (_that) {
case _VisaMapData():
return $default(_that.catalog,_that.outline);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( VisaCatalog catalog,  WorldOutline outline)?  $default,) {final _that = this;
switch (_that) {
case _VisaMapData() when $default != null:
return $default(_that.catalog,_that.outline);case _:
  return null;

}
}

}

/// @nodoc


class _VisaMapData implements VisaMapData {
  const _VisaMapData({required this.catalog, required this.outline});
  

@override final  VisaCatalog catalog;
@override final  WorldOutline outline;

/// Create a copy of VisaMapData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VisaMapDataCopyWith<_VisaMapData> get copyWith => __$VisaMapDataCopyWithImpl<_VisaMapData>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VisaMapData&&(identical(other.catalog, catalog) || other.catalog == catalog)&&(identical(other.outline, outline) || other.outline == outline));
}


@override
int get hashCode {
    return Object.hash(runtimeType,catalog,outline);
}

@override
String toString() {
    return 'VisaMapData(catalog: $catalog, outline: $outline)';
}


}

/// @nodoc
abstract mixin class _$VisaMapDataCopyWith<$Res> implements $VisaMapDataCopyWith<$Res> {
  factory _$VisaMapDataCopyWith(_VisaMapData value, $Res Function(_VisaMapData) _then) = __$VisaMapDataCopyWithImpl;
@override @useResult
$Res call({
 VisaCatalog catalog, WorldOutline outline
});


@override $VisaCatalogCopyWith<$Res> get catalog;@override $WorldOutlineCopyWith<$Res> get outline;

}
/// @nodoc
class __$VisaMapDataCopyWithImpl<$Res>
    implements _$VisaMapDataCopyWith<$Res> {
  __$VisaMapDataCopyWithImpl(this._self, this._then);

  final _VisaMapData _self;
  final $Res Function(_VisaMapData) _then;

/// Create a copy of VisaMapData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? catalog = null,Object? outline = null,}) {
  return _then(_VisaMapData(
catalog: null == catalog ? _self.catalog : catalog // ignore: cast_nullable_to_non_nullable
as VisaCatalog,outline: null == outline ? _self.outline : outline // ignore: cast_nullable_to_non_nullable
as WorldOutline,
  ));
}

/// Create a copy of VisaMapData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VisaCatalogCopyWith<$Res> get catalog {
  
  return $VisaCatalogCopyWith<$Res>(_self.catalog, (value) {
    return _then(_self.copyWith(catalog: value));
  });
}/// Create a copy of VisaMapData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorldOutlineCopyWith<$Res> get outline {
  
  return $WorldOutlineCopyWith<$Res>(_self.outline, (value) {
    return _then(_self.copyWith(outline: value));
  });
}
}

// dart format on
