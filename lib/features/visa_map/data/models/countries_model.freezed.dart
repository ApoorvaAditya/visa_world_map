// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'countries_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CountriesModel {

 Map<String, List<String>> get zones; List<CoverageModel> get coverage; List<PlaceModel> get places;
/// Create a copy of CountriesModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CountriesModelCopyWith<CountriesModel> get copyWith => _$CountriesModelCopyWithImpl<CountriesModel>(this as CountriesModel, _$identity);

  /// Serializes this CountriesModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CountriesModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CountriesModel&&const DeepCollectionEquality().equals(other.zones, _this.zones)&&const DeepCollectionEquality().equals(other.coverage, _this.coverage)&&const DeepCollectionEquality().equals(other.places, _this.places));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CountriesModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.zones),const DeepCollectionEquality().hash(_this.coverage),const DeepCollectionEquality().hash(_this.places));
}

@override
String toString() {
  final _this = this as CountriesModel;
  return 'CountriesModel(zones: ${_this.zones}, coverage: ${_this.coverage}, places: ${_this.places})';
}


}

/// @nodoc
abstract mixin class $CountriesModelCopyWith<$Res>  {
  factory $CountriesModelCopyWith(CountriesModel value, $Res Function(CountriesModel) _then) = _$CountriesModelCopyWithImpl;
@useResult
$Res call({
 Map<String, List<String>> zones, List<CoverageModel> coverage, List<PlaceModel> places
});




}
/// @nodoc
class _$CountriesModelCopyWithImpl<$Res>
    implements $CountriesModelCopyWith<$Res> {
  _$CountriesModelCopyWithImpl(this._self, this._then);

  final CountriesModel _self;
  final $Res Function(CountriesModel) _then;

/// Create a copy of CountriesModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? zones = null,Object? coverage = null,Object? places = null,}) {
  return _then(CountriesModel(
zones: null == zones ? _self.zones : zones // ignore: cast_nullable_to_non_nullable
as Map<String, List<String>>,coverage: null == coverage ? _self.coverage : coverage // ignore: cast_nullable_to_non_nullable
as List<CoverageModel>,places: null == places ? _self.places : places // ignore: cast_nullable_to_non_nullable
as List<PlaceModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [CountriesModel].
extension CountriesModelPatterns on CountriesModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CountriesModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CountriesModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CountriesModel value)  $default,){
final _that = this;
switch (_that) {
case _CountriesModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CountriesModel value)?  $default,){
final _that = this;
switch (_that) {
case _CountriesModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, List<String>> zones,  List<CoverageModel> coverage,  List<PlaceModel> places)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CountriesModel() when $default != null:
return $default(_that.zones,_that.coverage,_that.places);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, List<String>> zones,  List<CoverageModel> coverage,  List<PlaceModel> places)  $default,) {final _that = this;
switch (_that) {
case _CountriesModel():
return $default(_that.zones,_that.coverage,_that.places);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, List<String>> zones,  List<CoverageModel> coverage,  List<PlaceModel> places)?  $default,) {final _that = this;
switch (_that) {
case _CountriesModel() when $default != null:
return $default(_that.zones,_that.coverage,_that.places);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CountriesModel extends CountriesModel {
  const _CountriesModel({required  Map<String, List<String>> zones, required  List<CoverageModel> coverage, required  List<PlaceModel> places}): _zones = zones,_coverage = coverage,_places = places,super._();
  factory _CountriesModel.fromJson(Map<String, dynamic> json) => _$CountriesModelFromJson(json);

 final  Map<String, List<String>> _zones;
@override Map<String, List<String>> get zones {
  if (_zones is EqualUnmodifiableMapView) return _zones;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_zones);
}

 final  List<CoverageModel> _coverage;
@override List<CoverageModel> get coverage {
  if (_coverage is EqualUnmodifiableListView) return _coverage;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_coverage);
}

 final  List<PlaceModel> _places;
@override List<PlaceModel> get places {
  if (_places is EqualUnmodifiableListView) return _places;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_places);
}


/// Create a copy of CountriesModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CountriesModelCopyWith<_CountriesModel> get copyWith => __$CountriesModelCopyWithImpl<_CountriesModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CountriesModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CountriesModel&&const DeepCollectionEquality().equals(other.zones, _zones)&&const DeepCollectionEquality().equals(other.coverage, _coverage)&&const DeepCollectionEquality().equals(other.places, _places));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_zones),const DeepCollectionEquality().hash(_coverage),const DeepCollectionEquality().hash(_places));
}

@override
String toString() {
    return 'CountriesModel(zones: $zones, coverage: $coverage, places: $places)';
}


}

/// @nodoc
abstract mixin class _$CountriesModelCopyWith<$Res> implements $CountriesModelCopyWith<$Res> {
  factory _$CountriesModelCopyWith(_CountriesModel value, $Res Function(_CountriesModel) _then) = __$CountriesModelCopyWithImpl;
@override @useResult
$Res call({
 Map<String, List<String>> zones, List<CoverageModel> coverage, List<PlaceModel> places
});




}
/// @nodoc
class __$CountriesModelCopyWithImpl<$Res>
    implements _$CountriesModelCopyWith<$Res> {
  __$CountriesModelCopyWithImpl(this._self, this._then);

  final _CountriesModel _self;
  final $Res Function(_CountriesModel) _then;

/// Create a copy of CountriesModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? zones = null,Object? coverage = null,Object? places = null,}) {
  return _then(_CountriesModel(
zones: null == zones ? _self._zones : zones // ignore: cast_nullable_to_non_nullable
as Map<String, List<String>>,coverage: null == coverage ? _self._coverage : coverage // ignore: cast_nullable_to_non_nullable
as List<CoverageModel>,places: null == places ? _self._places : places // ignore: cast_nullable_to_non_nullable
as List<PlaceModel>,
  ));
}


}


/// @nodoc
mixin _$PlaceModel {

 String get code; List<String> get names; String? get flag; bool get issuesDocuments;
/// Create a copy of PlaceModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaceModelCopyWith<PlaceModel> get copyWith => _$PlaceModelCopyWithImpl<PlaceModel>(this as PlaceModel, _$identity);

  /// Serializes this PlaceModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PlaceModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaceModel&&(identical(other.code, _this.code) || other.code == _this.code)&&const DeepCollectionEquality().equals(other.names, _this.names)&&(identical(other.flag, _this.flag) || other.flag == _this.flag)&&(identical(other.issuesDocuments, _this.issuesDocuments) || other.issuesDocuments == _this.issuesDocuments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PlaceModel;
  return Object.hash(runtimeType,_this.code,const DeepCollectionEquality().hash(_this.names),_this.flag,_this.issuesDocuments);
}

@override
String toString() {
  final _this = this as PlaceModel;
  return 'PlaceModel(code: ${_this.code}, names: ${_this.names}, flag: ${_this.flag}, issuesDocuments: ${_this.issuesDocuments})';
}


}

/// @nodoc
abstract mixin class $PlaceModelCopyWith<$Res>  {
  factory $PlaceModelCopyWith(PlaceModel value, $Res Function(PlaceModel) _then) = _$PlaceModelCopyWithImpl;
@useResult
$Res call({
 String code, List<String> names, String? flag, bool issuesDocuments
});




}
/// @nodoc
class _$PlaceModelCopyWithImpl<$Res>
    implements $PlaceModelCopyWith<$Res> {
  _$PlaceModelCopyWithImpl(this._self, this._then);

  final PlaceModel _self;
  final $Res Function(PlaceModel) _then;

/// Create a copy of PlaceModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? names = null,Object? flag = freezed,Object? issuesDocuments = null,}) {
  return _then(PlaceModel(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,names: null == names ? _self.names : names // ignore: cast_nullable_to_non_nullable
as List<String>,flag: freezed == flag ? _self.flag : flag // ignore: cast_nullable_to_non_nullable
as String?,issuesDocuments: null == issuesDocuments ? _self.issuesDocuments : issuesDocuments // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PlaceModel].
extension PlaceModelPatterns on PlaceModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlaceModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlaceModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlaceModel value)  $default,){
final _that = this;
switch (_that) {
case _PlaceModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlaceModel value)?  $default,){
final _that = this;
switch (_that) {
case _PlaceModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  List<String> names,  String? flag,  bool issuesDocuments)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlaceModel() when $default != null:
return $default(_that.code,_that.names,_that.flag,_that.issuesDocuments);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  List<String> names,  String? flag,  bool issuesDocuments)  $default,) {final _that = this;
switch (_that) {
case _PlaceModel():
return $default(_that.code,_that.names,_that.flag,_that.issuesDocuments);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  List<String> names,  String? flag,  bool issuesDocuments)?  $default,) {final _that = this;
switch (_that) {
case _PlaceModel() when $default != null:
return $default(_that.code,_that.names,_that.flag,_that.issuesDocuments);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlaceModel extends PlaceModel {
  const _PlaceModel({required this.code, required  List<String> names, this.flag, this.issuesDocuments = false}): _names = names,super._();
  factory _PlaceModel.fromJson(Map<String, dynamic> json) => _$PlaceModelFromJson(json);

@override final  String code;
 final  List<String> _names;
@override List<String> get names {
  if (_names is EqualUnmodifiableListView) return _names;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_names);
}

@override final  String? flag;
@override@JsonKey() final  bool issuesDocuments;

/// Create a copy of PlaceModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlaceModelCopyWith<_PlaceModel> get copyWith => __$PlaceModelCopyWithImpl<_PlaceModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlaceModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlaceModel&&(identical(other.code, code) || other.code == code)&&const DeepCollectionEquality().equals(other.names, _names)&&(identical(other.flag, flag) || other.flag == flag)&&(identical(other.issuesDocuments, issuesDocuments) || other.issuesDocuments == issuesDocuments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,code,const DeepCollectionEquality().hash(_names),flag,issuesDocuments);
}

@override
String toString() {
    return 'PlaceModel(code: $code, names: $names, flag: $flag, issuesDocuments: $issuesDocuments)';
}


}

/// @nodoc
abstract mixin class _$PlaceModelCopyWith<$Res> implements $PlaceModelCopyWith<$Res> {
  factory _$PlaceModelCopyWith(_PlaceModel value, $Res Function(_PlaceModel) _then) = __$PlaceModelCopyWithImpl;
@override @useResult
$Res call({
 String code, List<String> names, String? flag, bool issuesDocuments
});




}
/// @nodoc
class __$PlaceModelCopyWithImpl<$Res>
    implements _$PlaceModelCopyWith<$Res> {
  __$PlaceModelCopyWithImpl(this._self, this._then);

  final _PlaceModel _self;
  final $Res Function(_PlaceModel) _then;

/// Create a copy of PlaceModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? names = null,Object? flag = freezed,Object? issuesDocuments = null,}) {
  return _then(_PlaceModel(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,names: null == names ? _self._names : names // ignore: cast_nullable_to_non_nullable
as List<String>,flag: freezed == flag ? _self.flag : flag // ignore: cast_nullable_to_non_nullable
as String?,issuesDocuments: null == issuesDocuments ? _self.issuesDocuments : issuesDocuments // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$CoverageModel {

 List<String> get issuers; List<String> get covers;
/// Create a copy of CoverageModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoverageModelCopyWith<CoverageModel> get copyWith => _$CoverageModelCopyWithImpl<CoverageModel>(this as CoverageModel, _$identity);

  /// Serializes this CoverageModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CoverageModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoverageModel&&const DeepCollectionEquality().equals(other.issuers, _this.issuers)&&const DeepCollectionEquality().equals(other.covers, _this.covers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CoverageModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.issuers),const DeepCollectionEquality().hash(_this.covers));
}

@override
String toString() {
  final _this = this as CoverageModel;
  return 'CoverageModel(issuers: ${_this.issuers}, covers: ${_this.covers})';
}


}

/// @nodoc
abstract mixin class $CoverageModelCopyWith<$Res>  {
  factory $CoverageModelCopyWith(CoverageModel value, $Res Function(CoverageModel) _then) = _$CoverageModelCopyWithImpl;
@useResult
$Res call({
 List<String> issuers, List<String> covers
});




}
/// @nodoc
class _$CoverageModelCopyWithImpl<$Res>
    implements $CoverageModelCopyWith<$Res> {
  _$CoverageModelCopyWithImpl(this._self, this._then);

  final CoverageModel _self;
  final $Res Function(CoverageModel) _then;

/// Create a copy of CoverageModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? issuers = null,Object? covers = null,}) {
  return _then(CoverageModel(
issuers: null == issuers ? _self.issuers : issuers // ignore: cast_nullable_to_non_nullable
as List<String>,covers: null == covers ? _self.covers : covers // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [CoverageModel].
extension CoverageModelPatterns on CoverageModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoverageModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoverageModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoverageModel value)  $default,){
final _that = this;
switch (_that) {
case _CoverageModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoverageModel value)?  $default,){
final _that = this;
switch (_that) {
case _CoverageModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> issuers,  List<String> covers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoverageModel() when $default != null:
return $default(_that.issuers,_that.covers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> issuers,  List<String> covers)  $default,) {final _that = this;
switch (_that) {
case _CoverageModel():
return $default(_that.issuers,_that.covers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> issuers,  List<String> covers)?  $default,) {final _that = this;
switch (_that) {
case _CoverageModel() when $default != null:
return $default(_that.issuers,_that.covers);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CoverageModel extends CoverageModel {
  const _CoverageModel({required  List<String> issuers, required  List<String> covers}): _issuers = issuers,_covers = covers,super._();
  factory _CoverageModel.fromJson(Map<String, dynamic> json) => _$CoverageModelFromJson(json);

 final  List<String> _issuers;
@override List<String> get issuers {
  if (_issuers is EqualUnmodifiableListView) return _issuers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_issuers);
}

 final  List<String> _covers;
@override List<String> get covers {
  if (_covers is EqualUnmodifiableListView) return _covers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_covers);
}


/// Create a copy of CoverageModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoverageModelCopyWith<_CoverageModel> get copyWith => __$CoverageModelCopyWithImpl<_CoverageModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CoverageModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoverageModel&&const DeepCollectionEquality().equals(other.issuers, _issuers)&&const DeepCollectionEquality().equals(other.covers, _covers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_issuers),const DeepCollectionEquality().hash(_covers));
}

@override
String toString() {
    return 'CoverageModel(issuers: $issuers, covers: $covers)';
}


}

/// @nodoc
abstract mixin class _$CoverageModelCopyWith<$Res> implements $CoverageModelCopyWith<$Res> {
  factory _$CoverageModelCopyWith(_CoverageModel value, $Res Function(_CoverageModel) _then) = __$CoverageModelCopyWithImpl;
@override @useResult
$Res call({
 List<String> issuers, List<String> covers
});




}
/// @nodoc
class __$CoverageModelCopyWithImpl<$Res>
    implements _$CoverageModelCopyWith<$Res> {
  __$CoverageModelCopyWithImpl(this._self, this._then);

  final _CoverageModel _self;
  final $Res Function(_CoverageModel) _then;

/// Create a copy of CoverageModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? issuers = null,Object? covers = null,}) {
  return _then(_CoverageModel(
issuers: null == issuers ? _self._issuers : issuers // ignore: cast_nullable_to_non_nullable
as List<String>,covers: null == covers ? _self._covers : covers // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
